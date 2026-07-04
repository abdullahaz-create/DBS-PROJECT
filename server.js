// ============================================================================
// SOFTWARE LICENSE KEY VAULT — Express Backend (Oracle DB, 17 Tables)
// ============================================================================

const express  = require('express');
const path     = require('path');
const oracledb = require('oracledb');

const app  = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

// ── Oracle Global Settings ──────────────────────────────────────────────────
oracledb.outFormat       = oracledb.OUT_FORMAT_OBJECT;   // rows as objects
oracledb.fetchAsString   = [oracledb.CLOB];              // CLOB → string
oracledb.autoCommit      = false;                        // explicit per-call

// ── Column-name normaliser (Oracle returns UPPERCASE, frontend expects lowercase)
function toLower(rows) {
  if (!Array.isArray(rows)) return rows;
  return rows.map(row => {
    const obj = {};
    for (const key of Object.keys(row)) obj[key.toLowerCase()] = row[key];
    return obj;
  });
}

// ── Oracle Connection Config ────────────────────────────────────────────────
const DB_CONFIG = {
  user:          'system',
  password:      'Abdullahaz@18',
  connectString: 'localhost:1521/orcl'
};

let pool;

// ── Helpers ─────────────────────────────────────────────────────────────────

/**
 * Execute a SELECT query and return an array of row objects.
 */
async function queryAll(sql, params = []) {
  let connection;
  try {
    connection = await pool.getConnection();
    const result = await connection.execute(sql, params);
    return toLower(result.rows);
  } finally {
    if (connection) await connection.close();
  }
}

/**
 * Execute an INSERT / UPDATE / DELETE statement.
 * If the SQL contains "RETURNING ... INTO :out_id", the last bind must be
 * { out_id: { dir: oracledb.BIND_OUT, type: oracledb.NUMBER } }
 * and we return its value as lastId.
 */
async function runSql(sql, params = {}) {
  let connection;
  try {
    connection = await pool.getConnection();
    const result = await connection.execute(sql, params, { autoCommit: true });
    return {
      lastId:  result.outBinds ? result.outBinds.out_id[0] : null,
      changes: result.rowsAffected
    };
  } finally {
    if (connection) await connection.close();
  }
}

/**
 * Call an Oracle stored procedure that returns a single SYS_REFCURSOR,
 * fetch all rows from the cursor, and return them as an array.
 */
async function callProcWithCursor(plsql, binds = {}) {
  let connection;
  try {
    connection = await pool.getConnection();
    const result = await connection.execute(plsql, {
      ...binds,
      cursor: { dir: oracledb.BIND_OUT, type: oracledb.CURSOR }
    });
    const cursor = result.outBinds.cursor;
    const rows   = [];
    let row;
    while ((row = await cursor.getRow())) rows.push(row);
    await cursor.close();
    return toLower(rows);
  } finally {
    if (connection) await connection.close();
  }
}

// ── Database Init ───────────────────────────────────────────────────────────
async function initDatabase() {
  try {
    pool = await oracledb.createPool(DB_CONFIG);
    // Test connection
    const conn = await pool.getConnection();
    console.log('✔  Connected to Oracle Database (connectString: ' + DB_CONFIG.connectString + ')');
    await conn.close();
  } catch (err) {
    console.error('\n❌  Could not connect to Oracle Database.\n');
    console.error('    Make sure:');
    console.error('    1. Oracle Database is running (check Oracle services)');
    console.error('    2. You have run oracle_schema.sql in SQL Developer to create the schema');
    console.error('    3. DB_CONFIG in server.js matches your Oracle credentials.\n');
    console.error('    Error:', err.message, '\n');
    process.exit(1);
  }
}


// ============================================================================
//  API ROUTES
// ============================================================================

// ── Universities ────────────────────────────────────────────────────────────
app.get('/api/universities', async (_req, res) => {
  try { res.json(await queryAll('SELECT * FROM UNIVERSITY')); }
  catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Departments ─────────────────────────────────────────────────────────────
app.get('/api/departments', async (_req, res) => {
  try {
    res.json(await queryAll(
      `SELECT d.*, u.name AS university_name
       FROM DEPARTMENT d
       INNER JOIN UNIVERSITY u ON d.university_id = u.university_id
       ORDER BY d.dept_name`
    ));
  } catch (e) { res.status(500).json({ error: e.message }); }
});

app.post('/api/departments', async (req, res) => {
  const { dept_name, dept_code, floor_no, building_name, dept_head, annual_sw_budget } = req.body;
  if (!dept_name) return res.status(400).json({ error: 'dept_name is required.' });
  try {
    const { lastId } = await runSql(
      `INSERT INTO DEPARTMENT (university_id, dept_name, dept_code, floor_no, building_name, dept_head, annual_sw_budget)
       VALUES (1, :1, :2, :3, :4, :5, :6) RETURNING dept_id INTO :out_id`,
      { '1': dept_name, '2': dept_code || null, '3': floor_no || null,
        '4': building_name || null, '5': dept_head || null, '6': annual_sw_budget || null,
        out_id: { dir: oracledb.BIND_OUT, type: oracledb.NUMBER } }
    );
    res.status(201).json({ message: 'Department created.', dept_id: lastId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Software ────────────────────────────────────────────────────────────────
app.get('/api/software', async (_req, res) => {
  try { res.json(await queryAll('SELECT * FROM SOFTWARE ORDER BY software_name')); }
  catch (e) { res.status(500).json({ error: e.message }); }
});

app.post('/api/software', async (req, res) => {
  const { software_name, category, version, platform, requires_hardware, is_open_source, official_website } = req.body;
  if (!software_name) return res.status(400).json({ error: 'software_name is required.' });
  try {
    const { lastId } = await runSql(
      `INSERT INTO SOFTWARE (software_name, category, version, platform, requires_hardware, is_open_source, official_website)
       VALUES (:1, :2, :3, :4, :5, :6, :7) RETURNING software_id INTO :out_id`,
      { '1': software_name, '2': category||null, '3': version||null, '4': platform||null,
        '5': requires_hardware||0, '6': is_open_source||0, '7': official_website||null,
        out_id: { dir: oracledb.BIND_OUT, type: oracledb.NUMBER } }
    );
    res.status(201).json({ message: 'Software registered.', software_id: lastId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Vendors ─────────────────────────────────────────────────────────────────
app.get('/api/vendors', async (_req, res) => {
  try { res.json(await queryAll('SELECT * FROM VENDOR ORDER BY vendor_name')); }
  catch (e) { res.status(500).json({ error: e.message }); }
});

app.post('/api/vendors', async (req, res) => {
  const { vendor_name, contact_person, email, country, support_url, contract_start, contract_end } = req.body;
  if (!vendor_name) return res.status(400).json({ error: 'vendor_name is required.' });
  try {
    const { lastId } = await runSql(
      `INSERT INTO VENDOR (vendor_name, contact_person, email, country, support_url, contract_start, contract_end)
       VALUES (:1, :2, :3, :4, :5, TO_DATE(:6, 'YYYY-MM-DD'), TO_DATE(:7, 'YYYY-MM-DD')) RETURNING vendor_id INTO :out_id`,
      { '1': vendor_name, '2': contact_person||null, '3': email||null, '4': country||null,
        '5': support_url||null, '6': contract_start||null, '7': contract_end||null,
        out_id: { dir: oracledb.BIND_OUT, type: oracledb.NUMBER } }
    );
    res.status(201).json({ message: 'Vendor added.', vendor_id: lastId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Licenses ────────────────────────────────────────────────────────────────
app.get('/api/licenses', async (_req, res) => {
  try {
    res.json(await queryAll(
      `SELECT l.license_id, l.license_key, l.expiry_date, l.status,
              l.license_type, l.seats_allowed, l.purchase_date,
              l.cost_per_seat, l.auto_renew,
              s.software_name, s.category,
              v.vendor_name,
              COALESCE((SELECT SUM(a.allocated_seats) FROM ALLOCATION a WHERE a.license_id = l.license_id AND a.status = 'Active'), 0) AS seats_used
       FROM LICENSE l
       INNER JOIN SOFTWARE s ON l.software_id = s.software_id
       LEFT  JOIN VENDOR v   ON l.vendor_id   = v.vendor_id
       ORDER BY s.software_name, l.license_id`
    ));
  } catch (e) { res.status(500).json({ error: e.message }); }
});

app.post('/api/licenses', async (req, res) => {
  const { software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew } = req.body;
  if (!software_id || !license_key) return res.status(400).json({ error: 'software_id and license_key are required.' });
  try {
    const { lastId } = await runSql(
      `INSERT INTO LICENSE (software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
       VALUES (:1, :2, TO_DATE(:3, 'YYYY-MM-DD'), :4, :5, :6, :7, TO_DATE(:8, 'YYYY-MM-DD'), :9, :10) RETURNING license_id INTO :out_id`,
      { '1': software_id, '2': license_key, '3': expiry_date||null, '4': status||'Active',
        '5': vendor_id||null, '6': license_type||null, '7': seats_allowed||null,
        '8': purchase_date||null, '9': cost_per_seat||null, '10': auto_renew||0,
        out_id: { dir: oracledb.BIND_OUT, type: oracledb.NUMBER } }
    );
    res.status(201).json({ message: 'License created.', license_id: lastId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Allocations ─────────────────────────────────────────────────────────────
app.post('/api/allocate', async (req, res) => {
  const { license_id, dept_id, allocated_by, allocated_seats } = req.body;
  if (!license_id || !dept_id) return res.status(400).json({ error: 'license_id and dept_id are required.' });
  try {
    const licRows = await queryAll('SELECT expiry_date FROM LICENSE WHERE license_id = :1', [license_id]);
    const licExpiry = licRows.length > 0 ? licRows[0].EXPIRY_DATE : null;

    const { lastId } = await runSql(
      `INSERT INTO ALLOCATION (license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
       VALUES (:1, :2, SYSDATE, :3, :4, :5, 'Active') RETURNING alloc_id INTO :out_id`,
      { '1': license_id, '2': dept_id, '3': allocated_by||null,
        '4': allocated_seats||1, '5': licExpiry,
        out_id: { dir: oracledb.BIND_OUT, type: oracledb.NUMBER } }
    );
    res.status(201).json({ message: 'License allocated.', alloc_id: lastId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

app.delete('/api/allocations/:id', async (req, res) => {
  try {
    const { changes } = await runSql(
      'DELETE FROM ALLOCATION WHERE alloc_id = :1',
      { '1': Number(req.params.id) }
    );
    if (changes === 0) return res.status(404).json({ error: 'Not found.' });
    res.json({ message: 'Allocation removed.' });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Dashboard (uses stored procedure) ───────────────────────────────────────
app.get('/api/dashboard', async (_req, res) => {
  try {
    const rows = await callProcWithCursor('BEGIN sp_GetDashboard(:cursor); END;');
    res.json(rows);
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Admin Users ─────────────────────────────────────────────────────────────
app.get('/api/admin-users', async (_req, res) => {
  try {
    res.json(await queryAll(
      `SELECT a.admin_id, a.username, a.full_name, a.email, a.role,
              a.is_active, a.two_fa_enabled, a.created_at,
              d.dept_name
       FROM ADMIN_USER a
       LEFT JOIN DEPARTMENT d ON a.dept_id = d.dept_id
       ORDER BY a.admin_id`
    ));
  } catch (e) { res.status(500).json({ error: e.message }); }
});

app.post('/api/admin-users', async (req, res) => {
  const { dept_id, username, password_hash, full_name, email, role } = req.body;
  if (!username || !password_hash) return res.status(400).json({ error: 'username and password_hash are required.' });
  try {
    const { lastId } = await runSql(
      `INSERT INTO ADMIN_USER (dept_id, username, password_hash, full_name, email, role)
       VALUES (:1, :2, :3, :4, :5, :6) RETURNING admin_id INTO :out_id`,
      { '1': dept_id||null, '2': username, '3': password_hash,
        '4': full_name||null, '5': email||null, '6': role||'Viewer',
        out_id: { dir: oracledb.BIND_OUT, type: oracledb.NUMBER } }
    );
    res.status(201).json({ message: 'Admin user created.', admin_id: lastId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── End Users ───────────────────────────────────────────────────────────────
app.get('/api/end-users', async (_req, res) => {
  try {
    res.json(await queryAll(
      `SELECT eu.*, d.dept_name
       FROM END_USER eu
       LEFT JOIN DEPARTMENT d ON eu.dept_id = d.dept_id
       ORDER BY eu.full_name`
    ));
  } catch (e) { res.status(500).json({ error: e.message }); }
});

app.post('/api/end-users', async (req, res) => {
  const { dept_id, full_name, email, designation, employee_id } = req.body;
  if (!full_name) return res.status(400).json({ error: 'full_name is required.' });
  try {
    const { lastId } = await runSql(
      `INSERT INTO END_USER (dept_id, full_name, email, designation, employee_id)
       VALUES (:1, :2, :3, :4, :5) RETURNING user_id INTO :out_id`,
      { '1': dept_id||null, '2': full_name, '3': email||null,
        '4': designation||null, '5': employee_id||null,
        out_id: { dir: oracledb.BIND_OUT, type: oracledb.NUMBER } }
    );
    res.status(201).json({ message: 'End user created.', user_id: lastId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Hardware ────────────────────────────────────────────────────────────────
app.get('/api/hardware', async (_req, res) => {
  try {
    res.json(await queryAll(
      `SELECT h.*, d.dept_name
       FROM HARDWARE h
       LEFT JOIN DEPARTMENT d ON h.dept_id = d.dept_id
       ORDER BY h.hardware_name`
    ));
  } catch (e) { res.status(500).json({ error: e.message }); }
});

app.post('/api/hardware', async (req, res) => {
  const { dept_id, hardware_name, hardware_type, serial_no, model, manufacturer, purchase_date, warranty_expiry, ip_address, mac_address, ram_gb, storage_gb, cpu_cores, has_gpu, status } = req.body;
  if (!hardware_name) return res.status(400).json({ error: 'hardware_name is required.' });
  try {
    const { lastId } = await runSql(
      `INSERT INTO HARDWARE (dept_id, hardware_name, hardware_type, serial_no, model, manufacturer, purchase_date, warranty_expiry, ip_address, mac_address, ram_gb, storage_gb, cpu_cores, has_gpu, status)
       VALUES (:1, :2, :3, :4, :5, :6, TO_DATE(:7, 'YYYY-MM-DD'), TO_DATE(:8, 'YYYY-MM-DD'), :9, :10, :11, :12, :13, :14, :15) RETURNING hardware_id INTO :out_id`,
      { '1': dept_id||null, '2': hardware_name, '3': hardware_type||null, '4': serial_no||null,
        '5': model||null, '6': manufacturer||null, '7': purchase_date||null, '8': warranty_expiry||null,
        '9': ip_address||null, '10': mac_address||null, '11': ram_gb||null, '12': storage_gb||null,
        '13': cpu_cores||null, '14': has_gpu||0, '15': status||'Active',
        out_id: { dir: oracledb.BIND_OUT, type: oracledb.NUMBER } }
    );
    res.status(201).json({ message: 'Hardware added.', hardware_id: lastId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Audit Log ───────────────────────────────────────────────────────────────
app.get('/api/audit-log', async (_req, res) => {
  try {
    res.json(await queryAll(
      `SELECT al.log_id, al.admin_id, al.action_type, al.entity_affected,
              al.entity_id, al.old_value, al.new_value, al.log_timestamp,
              al.ip_address,
              au.username, au.full_name AS admin_name
       FROM AUDIT_LOG al
       LEFT JOIN ADMIN_USER au ON al.admin_id = au.admin_id
       ORDER BY al.log_timestamp DESC
       FETCH FIRST 100 ROWS ONLY`
    ));
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Notifications ───────────────────────────────────────────────────────────
app.get('/api/notifications', async (_req, res) => {
  try {
    res.json(await queryAll(
      `SELECT n.*, au.username AS admin_username,
              l.license_key
       FROM NOTIFICATION n
       LEFT JOIN ADMIN_USER au ON n.admin_id   = au.admin_id
       LEFT JOIN LICENSE l     ON n.license_id  = l.license_id
       WHERE n.is_read = 0
       ORDER BY n.sent_at DESC`
    ));
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── Renewal Requests ────────────────────────────────────────────────────────
app.get('/api/renewal-requests', async (_req, res) => {
  try {
    res.json(await queryAll(
      `SELECT rr.*,
              l.license_key,
              s.software_name,
              req.username AS requested_by_username,
              apr.username AS approved_by_username
       FROM RENEWAL_REQUEST rr
       LEFT JOIN LICENSE l       ON rr.license_id   = l.license_id
       LEFT JOIN SOFTWARE s      ON l.software_id    = s.software_id
       LEFT JOIN ADMIN_USER req  ON rr.requested_by  = req.admin_id
       LEFT JOIN ADMIN_USER apr  ON rr.approved_by   = apr.admin_id
       ORDER BY rr.requested_date DESC`
    ));
  } catch (e) { res.status(500).json({ error: e.message }); }
});

app.post('/api/renewal-requests', async (req, res) => {
  const { license_id, requested_by, required_by_date, justification, new_cost_estimate } = req.body;
  if (!license_id || !requested_by) return res.status(400).json({ error: 'license_id and requested_by are required.' });
  try {
    const { lastId } = await runSql(
      `INSERT INTO RENEWAL_REQUEST (license_id, requested_by, required_by_date, justification, new_cost_estimate)
       VALUES (:1, :2, TO_DATE(:3, 'YYYY-MM-DD'), :4, :5) RETURNING req_id INTO :out_id`,
      { '1': license_id, '2': requested_by, '3': required_by_date||null,
        '4': justification||null, '5': new_cost_estimate||null,
        out_id: { dir: oracledb.BIND_OUT, type: oracledb.NUMBER } }
    );
    res.status(201).json({ message: 'Renewal request submitted.', req_id: lastId });
  } catch (e) { res.status(500).json({ error: e.message }); }
});

// ── SPA Fallback ────────────────────────────────────────────────────────────
app.get('*', (_req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

// ── Start ───────────────────────────────────────────────────────────────────
initDatabase().then(() => {
  app.listen(PORT, () => {
    console.log(`\n🔑  License Key Vault running → http://localhost:${PORT}\n`);
  });
}).catch(err => { console.error('DB init failed:', err); process.exit(1); });
