-- ============================================================================
-- SOFTWARE LICENSE KEY VAULT — Oracle Database Schema (17 Tables)
-- ============================================================================
-- Normalization: All tables satisfy Third Normal Form (3NF).
-- Foreign keys enforce referential integrity across the schema.
-- Stored Procedures handle complex business logic.
-- ============================================================================
-- NOTE: Run this script in Oracle SQL Developer as SYSTEM user
--       or your designated schema user.
-- ============================================================================


-- ============================================================================
-- SECTION 0: CLEANUP — Drop existing objects (reverse dependency order)
-- ============================================================================

-- Drop Triggers
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_LICENSE_AUDIT_LOG'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_RENEWAL_REQUEST_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_NOTIFICATION_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_AUDIT_LOG_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_LICENSE_USAGE_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_SW_HW_REQUIREMENT_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_DEPT_CONTACT_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_SOFTWARE_OS_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_VENDOR_PLATFORM_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_END_USER_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_HARDWARE_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_ALLOCATION_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_LICENSE_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_ADMIN_USER_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_VENDOR_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_SOFTWARE_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_DEPARTMENT_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TRIGGER TRG_UNIVERSITY_BI'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- Drop View
BEGIN EXECUTE IMMEDIATE 'DROP VIEW V_LICENSE_SUMMARY'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- Drop Procedures
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE sp_AllocateLicense'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE sp_RevokeLicenseAllocation'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE sp_GetDashboard'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE sp_GetLicenseDetails'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE sp_SubmitRenewalRequest'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE sp_ApproveRenewalRequest'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE sp_CheckExpiringLicenses'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP PROCEDURE sp_GetDepartmentReport'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- Drop Tables (reverse dependency order)
BEGIN EXECUTE IMMEDIATE 'DROP TABLE RENEWAL_REQUEST CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE NOTIFICATION CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE AUDIT_LOG CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE LICENSE_USAGE CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE SW_HW_REQUIREMENT CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE DEPT_CONTACT CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE SOFTWARE_OS CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE VENDOR_PLATFORM CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE END_USER CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE HARDWARE CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE ALLOCATION CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE LICENSE CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE ADMIN_USER CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE VENDOR CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE SOFTWARE CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE DEPARTMENT CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP TABLE UNIVERSITY CASCADE CONSTRAINTS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/

-- Drop Sequences
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_UNIVERSITY'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_DEPARTMENT'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_SOFTWARE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_VENDOR'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_ADMIN_USER'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_LICENSE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_ALLOCATION'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_VENDOR_PLATFORM'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_SOFTWARE_OS'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_DEPT_CONTACT'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_END_USER'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_HARDWARE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_SW_HW_REQUIREMENT'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_LICENSE_USAGE'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_AUDIT_LOG'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_NOTIFICATION'; EXCEPTION WHEN OTHERS THEN NULL; END;
/
BEGIN EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_RENEWAL_REQUEST'; EXCEPTION WHEN OTHERS THEN NULL; END;
/


-- ============================================================================
-- SECTION 1A: SEQUENCES (replace AUTO_INCREMENT)
-- ============================================================================

CREATE SEQUENCE SEQ_UNIVERSITY       START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_DEPARTMENT       START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_SOFTWARE         START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_VENDOR           START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_ADMIN_USER       START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_LICENSE          START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_ALLOCATION       START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_VENDOR_PLATFORM  START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_SOFTWARE_OS      START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_DEPT_CONTACT     START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_END_USER         START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_HARDWARE         START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_SW_HW_REQUIREMENT START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_LICENSE_USAGE    START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_AUDIT_LOG        START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_NOTIFICATION     START WITH 1 INCREMENT BY 1 NOCACHE;
CREATE SEQUENCE SEQ_RENEWAL_REQUEST  START WITH 1 INCREMENT BY 1 NOCACHE;


-- ============================================================================
-- SECTION 1B: TABLE CREATION (17 Tables)
-- ============================================================================

-- --------------------------------------------------------------------------
-- 1. UNIVERSITY
-- 1NF: All columns are atomic. No repeating groups.
-- 2NF: All non-key columns depend on the single PK university_id.
-- 3NF: No transitive dependencies.
-- --------------------------------------------------------------------------
CREATE TABLE UNIVERSITY (
    university_id    NUMBER(10)     PRIMARY KEY,
    name             VARCHAR2(200)  NOT NULL,
    location         VARCHAR2(200),
    established_year NUMBER(10),
    website          VARCHAR2(255),
    contact_email    VARCHAR2(100),
    phone_no         VARCHAR2(30),
    total_budget     NUMBER(15,2)
);


-- --------------------------------------------------------------------------
-- 2. DEPARTMENT
-- 1NF: Atomic values only.
-- 2NF: Every column depends on dept_id (single-column PK).
-- 3NF: dept_head, floor_no, building_name describe the department directly.
-- --------------------------------------------------------------------------
CREATE TABLE DEPARTMENT (
    dept_id          NUMBER(10)     PRIMARY KEY,
    university_id    NUMBER(10)     NOT NULL,
    dept_name        VARCHAR2(100)  NOT NULL,
    dept_code        VARCHAR2(10)   UNIQUE,
    floor_no         NUMBER(10),
    building_name    VARCHAR2(50),
    dept_head        VARCHAR2(100),
    annual_sw_budget NUMBER(12,2),

    CONSTRAINT FK_DEPT_UNIV FOREIGN KEY (university_id) REFERENCES UNIVERSITY(university_id)
        ON DELETE CASCADE
);


-- --------------------------------------------------------------------------
-- 3. SOFTWARE
-- 1NF: Atomic values. Platform is a single value per row.
-- 2NF: All columns depend on software_id.
-- 3NF: No transitive dependencies.
-- --------------------------------------------------------------------------
CREATE TABLE SOFTWARE (
    software_id      NUMBER(10)     PRIMARY KEY,
    software_name    VARCHAR2(100)  NOT NULL,
    category         VARCHAR2(50),
    version          VARCHAR2(20),
    platform         VARCHAR2(30),
    requires_hardware NUMBER(1)     DEFAULT 0,
    is_open_source   NUMBER(1)      DEFAULT 0,
    official_website VARCHAR2(255),

    CONSTRAINT CHK_SW_PLATFORM CHECK (platform IN ('Windows','Linux','macOS','Cross-platform'))
);


-- --------------------------------------------------------------------------
-- 4. VENDOR
-- 1NF: Atomic values. One vendor per row.
-- 2NF: All columns depend on vendor_id.
-- 3NF: No transitive dependencies.
-- --------------------------------------------------------------------------
CREATE TABLE VENDOR (
    vendor_id        NUMBER(10)     PRIMARY KEY,
    vendor_name      VARCHAR2(100)  NOT NULL,
    contact_person   VARCHAR2(100),
    email            VARCHAR2(100),
    country          VARCHAR2(50),
    support_url      VARCHAR2(255),
    contract_start   DATE,
    contract_end     DATE
);


-- --------------------------------------------------------------------------
-- 5. ADMIN_USER
-- 1NF: Atomic values.
-- 2NF: All columns depend on admin_id.
-- 3NF: dept_id is a FK (not transitive).
-- --------------------------------------------------------------------------
CREATE TABLE ADMIN_USER (
    admin_id         NUMBER(10)     PRIMARY KEY,
    dept_id          NUMBER(10),
    username         VARCHAR2(50)   NOT NULL UNIQUE,
    password_hash    VARCHAR2(255)  NOT NULL,
    full_name        VARCHAR2(100),
    email            VARCHAR2(100)  UNIQUE,
    role             VARCHAR2(30)   DEFAULT 'Viewer',
    is_active        NUMBER(1)      DEFAULT 1,
    two_fa_enabled   NUMBER(1)      DEFAULT 0,
    created_at       TIMESTAMP      DEFAULT SYSTIMESTAMP,

    CONSTRAINT CHK_ADMIN_ROLE CHECK (role IN ('SuperAdmin','DeptAdmin','Viewer')),
    CONSTRAINT FK_ADMIN_DEPT FOREIGN KEY (dept_id) REFERENCES DEPARTMENT(dept_id)
        ON DELETE SET NULL
);


-- --------------------------------------------------------------------------
-- 6. LICENSE
-- 1NF: Atomic values. Each license key is one row.
-- 2NF: All columns depend on license_id.
-- 3NF: vendor info is in VENDOR table (no transitive dependency).
--       seats_used is computed dynamically, NOT stored.
--       total_cost = seats_allowed * cost_per_seat, also computed dynamically.
-- --------------------------------------------------------------------------
CREATE TABLE LICENSE (
    license_id       NUMBER(10)     PRIMARY KEY,
    software_id      NUMBER(10)     NOT NULL,
    license_key      VARCHAR2(50)   NOT NULL,
    expiry_date      DATE,
    status           VARCHAR2(20)   DEFAULT 'Active',
    vendor_id        NUMBER(10),
    license_type     VARCHAR2(30),
    seats_allowed    NUMBER(10),
    purchase_date    DATE,
    cost_per_seat    NUMBER(10,2),
    auto_renew       NUMBER(1)      DEFAULT 0,

    CONSTRAINT CHK_LIC_TYPE CHECK (license_type IN ('Perpetual','Subscription','Trial','Academic','Volume','OEM')),
    CONSTRAINT FK_LIC_SW FOREIGN KEY (software_id) REFERENCES SOFTWARE(software_id) ON DELETE CASCADE,
    CONSTRAINT FK_LIC_VENDOR FOREIGN KEY (vendor_id) REFERENCES VENDOR(vendor_id) ON DELETE SET NULL
);


-- --------------------------------------------------------------------------
-- 7. ALLOCATION
-- 1NF: Atomic values.
-- 2NF: All columns depend on alloc_id.
-- 3NF: allocated_by references ADMIN_USER (no transitive dependency).
-- --------------------------------------------------------------------------
CREATE TABLE ALLOCATION (
    alloc_id         NUMBER(10)     PRIMARY KEY,
    license_id       NUMBER(10)     NOT NULL,
    dept_id          NUMBER(10)     NOT NULL,
    allocation_date  DATE,
    allocated_by     NUMBER(10),
    allocated_seats  NUMBER(10),
    expiry_date      DATE,
    status           VARCHAR2(30)   DEFAULT 'Active',

    CONSTRAINT CHK_ALLOC_STATUS CHECK (status IN ('Active','Expired','Revoked')),
    CONSTRAINT FK_ALLOC_LIC FOREIGN KEY (license_id) REFERENCES LICENSE(license_id) ON DELETE CASCADE,
    CONSTRAINT FK_ALLOC_DEPT FOREIGN KEY (dept_id) REFERENCES DEPARTMENT(dept_id) ON DELETE CASCADE,
    CONSTRAINT FK_ALLOC_ADMIN FOREIGN KEY (allocated_by) REFERENCES ADMIN_USER(admin_id) ON DELETE SET NULL
);


-- --------------------------------------------------------------------------
-- 8. VENDOR_PLATFORM
-- 1NF: One platform per row (decomposed from a potential multi-value column).
-- 2NF: Both columns depend on vp_id.
-- 3NF: vendor_id is a FK, not a transitive dependency.
-- --------------------------------------------------------------------------
CREATE TABLE VENDOR_PLATFORM (
    vp_id            NUMBER(10)     PRIMARY KEY,
    vendor_id        NUMBER(10)     NOT NULL,
    platform         VARCHAR2(30)   NOT NULL,

    CONSTRAINT FK_VP_VENDOR FOREIGN KEY (vendor_id) REFERENCES VENDOR(vendor_id) ON DELETE CASCADE
);


-- --------------------------------------------------------------------------
-- 9. SOFTWARE_OS
-- 1NF: One OS per row — avoids storing comma-separated OS lists.
-- 2NF: All columns depend on so_id.
-- 3NF: No transitive dependencies.
-- --------------------------------------------------------------------------
CREATE TABLE SOFTWARE_OS (
    so_id            NUMBER(10)     PRIMARY KEY,
    software_id      NUMBER(10)     NOT NULL,
    os_name          VARCHAR2(50)   NOT NULL,

    CONSTRAINT FK_SOS_SW FOREIGN KEY (software_id) REFERENCES SOFTWARE(software_id) ON DELETE CASCADE
);


-- --------------------------------------------------------------------------
-- 10. DEPT_CONTACT
-- 1NF: One contact per row.
-- 2NF: All columns depend on contact_id.
-- 3NF: Separated from DEPARTMENT to allow multiple contacts per dept.
-- --------------------------------------------------------------------------
CREATE TABLE DEPT_CONTACT (
    contact_id       NUMBER(10)     PRIMARY KEY,
    dept_id          NUMBER(10)     NOT NULL,
    email            VARCHAR2(100),
    contact_type     VARCHAR2(30),

    CONSTRAINT CHK_DC_TYPE CHECK (contact_type IN ('Primary','Secondary')),
    CONSTRAINT FK_DC_DEPT FOREIGN KEY (dept_id) REFERENCES DEPARTMENT(dept_id) ON DELETE CASCADE
);


-- --------------------------------------------------------------------------
-- 11. END_USER
-- 1NF: Atomic values. One user per row.
-- 2NF: All columns depend on user_id.
-- 3NF: dept_id is a FK. Designation describes the user, not the department.
-- --------------------------------------------------------------------------
CREATE TABLE END_USER (
    user_id          NUMBER(10)     PRIMARY KEY,
    dept_id          NUMBER(10),
    full_name        VARCHAR2(100)  NOT NULL,
    email            VARCHAR2(100)  UNIQUE,
    designation      VARCHAR2(30),
    employee_id      VARCHAR2(20)   UNIQUE,
    is_active        NUMBER(1)      DEFAULT 1,
    registered_date  DATE           DEFAULT SYSDATE,

    CONSTRAINT CHK_EU_DESIG CHECK (designation IN ('Faculty','Staff','Student','LabTech')),
    CONSTRAINT FK_EU_DEPT FOREIGN KEY (dept_id) REFERENCES DEPARTMENT(dept_id) ON DELETE SET NULL
);


-- --------------------------------------------------------------------------
-- 12. HARDWARE
-- 1NF: Atomic values. One device per row.
-- 2NF: All columns depend on hardware_id.
-- 3NF: dept_id is a FK. Hardware specs describe the device directly.
-- --------------------------------------------------------------------------
CREATE TABLE HARDWARE (
    hardware_id      NUMBER(10)     PRIMARY KEY,
    dept_id          NUMBER(10),
    hardware_name    VARCHAR2(100)  NOT NULL,
    hardware_type    VARCHAR2(30),
    serial_no        VARCHAR2(50)   UNIQUE,
    model            VARCHAR2(100),
    manufacturer     VARCHAR2(50),
    purchase_date    DATE,
    warranty_expiry  DATE,
    ip_address       VARCHAR2(45)   UNIQUE,
    mac_address      VARCHAR2(17)   UNIQUE,
    ram_gb           NUMBER(10),
    storage_gb       NUMBER(10),
    cpu_cores        NUMBER(10),
    has_gpu          NUMBER(1)      DEFAULT 0,
    status           VARCHAR2(30)   DEFAULT 'Active',

    CONSTRAINT CHK_HW_TYPE CHECK (hardware_type IN ('Server','Workstation','GPU_Node','Network_Device','Peripheral')),
    CONSTRAINT CHK_HW_STATUS CHECK (status IN ('Active','Inactive','Maintenance')),
    CONSTRAINT FK_HW_DEPT FOREIGN KEY (dept_id) REFERENCES DEPARTMENT(dept_id) ON DELETE SET NULL
);


-- --------------------------------------------------------------------------
-- 13. SW_HW_REQUIREMENT
-- 1NF: One requirement mapping per row.
-- 2NF: All columns depend on req_id.
-- 3NF: Separates hardware requirements from SOFTWARE table.
-- --------------------------------------------------------------------------
CREATE TABLE SW_HW_REQUIREMENT (
    req_id           NUMBER(10)     PRIMARY KEY,
    software_id      NUMBER(10)     NOT NULL,
    hardware_id      NUMBER(10)     NOT NULL,
    min_ram_gb       NUMBER(10),
    min_storage_gb   NUMBER(10),
    min_cpu_cores    NUMBER(10),
    gpu_required     NUMBER(1)      DEFAULT 0,
    notes            CLOB,

    CONSTRAINT FK_SHWR_SW FOREIGN KEY (software_id) REFERENCES SOFTWARE(software_id) ON DELETE CASCADE,
    CONSTRAINT FK_SHWR_HW FOREIGN KEY (hardware_id) REFERENCES HARDWARE(hardware_id) ON DELETE CASCADE
);


-- --------------------------------------------------------------------------
-- 14. LICENSE_USAGE
-- 1NF: One activation record per row.
-- 2NF: All columns depend on usage_id.
-- 3NF: alloc_id, user_id, hardware_id are FKs — no transitive deps.
-- --------------------------------------------------------------------------
CREATE TABLE LICENSE_USAGE (
    usage_id           NUMBER(10)     PRIMARY KEY,
    alloc_id           NUMBER(10)     NOT NULL,
    user_id            NUMBER(10),
    hardware_id        NUMBER(10),
    activation_date    DATE,
    last_used          DATE,
    status             VARCHAR2(30)   DEFAULT 'Active',
    machine_fingerprint VARCHAR2(50),
    activation_method  VARCHAR2(30),

    CONSTRAINT CHK_LU_STATUS CHECK (status IN ('Active','Revoked','Transferred')),
    CONSTRAINT CHK_LU_METHOD CHECK (activation_method IN ('Online','Offline','KeyFile')),
    CONSTRAINT FK_LU_ALLOC FOREIGN KEY (alloc_id) REFERENCES ALLOCATION(alloc_id) ON DELETE CASCADE,
    CONSTRAINT FK_LU_USER FOREIGN KEY (user_id) REFERENCES END_USER(user_id) ON DELETE SET NULL,
    CONSTRAINT FK_LU_HW FOREIGN KEY (hardware_id) REFERENCES HARDWARE(hardware_id) ON DELETE SET NULL
);


-- --------------------------------------------------------------------------
-- 15. AUDIT_LOG
-- 1NF: Atomic values. One log entry per row.
-- 2NF: All columns depend on log_id.
-- 3NF: admin_id is a FK.
-- NOTE: 'timestamp' is a reserved word in Oracle, renamed to 'log_timestamp'.
-- --------------------------------------------------------------------------
CREATE TABLE AUDIT_LOG (
    log_id           NUMBER(10)     PRIMARY KEY,
    admin_id         NUMBER(10),
    action_type      VARCHAR2(30),
    entity_affected  VARCHAR2(50),
    entity_id        NUMBER(10),
    old_value        CLOB,
    new_value        CLOB,
    log_timestamp    TIMESTAMP      DEFAULT SYSTIMESTAMP,
    ip_address       VARCHAR2(45),

    CONSTRAINT CHK_AL_ACTION CHECK (action_type IN ('ADD','UPDATE','DELETE','ACTIVATE','REVOKE','LOGIN')),
    CONSTRAINT FK_AL_ADMIN FOREIGN KEY (admin_id) REFERENCES ADMIN_USER(admin_id) ON DELETE SET NULL
);


-- --------------------------------------------------------------------------
-- 16. NOTIFICATION
-- 1NF: Atomic values. One notification per row.
-- 2NF: All columns depend on notif_id.
-- 3NF: admin_id and license_id are FKs.
-- --------------------------------------------------------------------------
CREATE TABLE NOTIFICATION (
    notif_id         NUMBER(10)     PRIMARY KEY,
    admin_id         NUMBER(10),
    license_id       NUMBER(10),
    notif_type       VARCHAR2(30),
    message          CLOB,
    sent_at          TIMESTAMP      DEFAULT SYSTIMESTAMP,
    is_read          NUMBER(1)      DEFAULT 0,
    channel          VARCHAR2(30),

    CONSTRAINT CHK_NF_TYPE CHECK (notif_type IN ('ExpiryWarning','OverUsage','NewLicense','HardwareMismatch','SystemAlert')),
    CONSTRAINT CHK_NF_CHANNEL CHECK (channel IN ('Email','Dashboard','SMS')),
    CONSTRAINT FK_NF_ADMIN FOREIGN KEY (admin_id) REFERENCES ADMIN_USER(admin_id) ON DELETE SET NULL,
    CONSTRAINT FK_NF_LIC FOREIGN KEY (license_id) REFERENCES LICENSE(license_id) ON DELETE SET NULL
);


-- --------------------------------------------------------------------------
-- 17. RENEWAL_REQUEST
-- 1NF: Atomic values. One request per row.
-- 2NF: All columns depend on req_id.
-- 3NF: requested_by and approved_by are FKs to ADMIN_USER.
-- --------------------------------------------------------------------------
CREATE TABLE RENEWAL_REQUEST (
    req_id             NUMBER(10)     PRIMARY KEY,
    license_id         NUMBER(10),
    requested_by       NUMBER(10),
    requested_date     DATE           DEFAULT SYSDATE,
    required_by_date   DATE,
    justification      CLOB,
    status             VARCHAR2(30)   DEFAULT 'Pending',
    approved_by        NUMBER(10),
    approved_date      DATE,
    new_cost_estimate  NUMBER(10,2),

    CONSTRAINT CHK_RR_STATUS CHECK (status IN ('Pending','Approved','Rejected','Completed')),
    CONSTRAINT FK_RR_LIC FOREIGN KEY (license_id) REFERENCES LICENSE(license_id) ON DELETE SET NULL,
    CONSTRAINT FK_RR_REQ FOREIGN KEY (requested_by) REFERENCES ADMIN_USER(admin_id) ON DELETE SET NULL,
    CONSTRAINT FK_RR_APR FOREIGN KEY (approved_by) REFERENCES ADMIN_USER(admin_id) ON DELETE SET NULL
);


-- ============================================================================
-- SECTION 1C: BEFORE-INSERT TRIGGERS (auto-increment emulation)
-- ============================================================================

CREATE OR REPLACE TRIGGER TRG_UNIVERSITY_BI
BEFORE INSERT ON UNIVERSITY
FOR EACH ROW
BEGIN
    IF :NEW.university_id IS NULL THEN
        :NEW.university_id := SEQ_UNIVERSITY.NEXTVAL;
    ELSE
        -- Advance sequence past the explicitly provided ID if needed
        WHILE SEQ_UNIVERSITY.CURRVAL < :NEW.university_id LOOP
            DECLARE v_dummy NUMBER; BEGIN v_dummy := SEQ_UNIVERSITY.NEXTVAL; END;
        END LOOP;
    END IF;
END;
/

-- Simpler triggers for all tables: assign from sequence if PK is null
CREATE OR REPLACE TRIGGER TRG_DEPARTMENT_BI
BEFORE INSERT ON DEPARTMENT
FOR EACH ROW
WHEN (NEW.dept_id IS NULL)
BEGIN
    :NEW.dept_id := SEQ_DEPARTMENT.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_SOFTWARE_BI
BEFORE INSERT ON SOFTWARE
FOR EACH ROW
WHEN (NEW.software_id IS NULL)
BEGIN
    :NEW.software_id := SEQ_SOFTWARE.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_VENDOR_BI
BEFORE INSERT ON VENDOR
FOR EACH ROW
WHEN (NEW.vendor_id IS NULL)
BEGIN
    :NEW.vendor_id := SEQ_VENDOR.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_ADMIN_USER_BI
BEFORE INSERT ON ADMIN_USER
FOR EACH ROW
WHEN (NEW.admin_id IS NULL)
BEGIN
    :NEW.admin_id := SEQ_ADMIN_USER.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_LICENSE_BI
BEFORE INSERT ON LICENSE
FOR EACH ROW
WHEN (NEW.license_id IS NULL)
BEGIN
    :NEW.license_id := SEQ_LICENSE.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_ALLOCATION_BI
BEFORE INSERT ON ALLOCATION
FOR EACH ROW
WHEN (NEW.alloc_id IS NULL)
BEGIN
    :NEW.alloc_id := SEQ_ALLOCATION.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_VENDOR_PLATFORM_BI
BEFORE INSERT ON VENDOR_PLATFORM
FOR EACH ROW
WHEN (NEW.vp_id IS NULL)
BEGIN
    :NEW.vp_id := SEQ_VENDOR_PLATFORM.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_SOFTWARE_OS_BI
BEFORE INSERT ON SOFTWARE_OS
FOR EACH ROW
WHEN (NEW.so_id IS NULL)
BEGIN
    :NEW.so_id := SEQ_SOFTWARE_OS.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_DEPT_CONTACT_BI
BEFORE INSERT ON DEPT_CONTACT
FOR EACH ROW
WHEN (NEW.contact_id IS NULL)
BEGIN
    :NEW.contact_id := SEQ_DEPT_CONTACT.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_END_USER_BI
BEFORE INSERT ON END_USER
FOR EACH ROW
WHEN (NEW.user_id IS NULL)
BEGIN
    :NEW.user_id := SEQ_END_USER.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_HARDWARE_BI
BEFORE INSERT ON HARDWARE
FOR EACH ROW
WHEN (NEW.hardware_id IS NULL)
BEGIN
    :NEW.hardware_id := SEQ_HARDWARE.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_SW_HW_REQUIREMENT_BI
BEFORE INSERT ON SW_HW_REQUIREMENT
FOR EACH ROW
WHEN (NEW.req_id IS NULL)
BEGIN
    :NEW.req_id := SEQ_SW_HW_REQUIREMENT.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_LICENSE_USAGE_BI
BEFORE INSERT ON LICENSE_USAGE
FOR EACH ROW
WHEN (NEW.usage_id IS NULL)
BEGIN
    :NEW.usage_id := SEQ_LICENSE_USAGE.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_AUDIT_LOG_BI
BEFORE INSERT ON AUDIT_LOG
FOR EACH ROW
WHEN (NEW.log_id IS NULL)
BEGIN
    :NEW.log_id := SEQ_AUDIT_LOG.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_NOTIFICATION_BI
BEFORE INSERT ON NOTIFICATION
FOR EACH ROW
WHEN (NEW.notif_id IS NULL)
BEGIN
    :NEW.notif_id := SEQ_NOTIFICATION.NEXTVAL;
END;
/

CREATE OR REPLACE TRIGGER TRG_RENEWAL_REQUEST_BI
BEFORE INSERT ON RENEWAL_REQUEST
FOR EACH ROW
WHEN (NEW.req_id IS NULL)
BEGIN
    :NEW.req_id := SEQ_RENEWAL_REQUEST.NEXTVAL;
END;
/

-- Fix the UNIVERSITY trigger to be simpler (the WHILE loop version has issues)
CREATE OR REPLACE TRIGGER TRG_UNIVERSITY_BI
BEFORE INSERT ON UNIVERSITY
FOR EACH ROW
WHEN (NEW.university_id IS NULL)
BEGIN
    :NEW.university_id := SEQ_UNIVERSITY.NEXTVAL;
END;
/


-- ============================================================================
-- SECTION 2: SEED DATA INSERTION
-- ============================================================================

-- University
INSERT INTO UNIVERSITY (university_id, name, location, established_year, website, contact_email, phone_no, total_budget)
VALUES (1, 'University of Engineering and Technology, Taxila', 'Taxila, Punjab, Pakistan', 1993, 'https://www.uettaxila.edu.pk', 'info@uettaxila.edu.pk', '+92-51-9047401', 50000000.00);

-- Vendors
INSERT INTO VENDOR (vendor_id, vendor_name, contact_person, email, country, support_url, contract_start, contract_end)
VALUES (1, 'MathWorks',  'John Smith',    'sales@mathworks.com',  'USA', 'https://mathworks.com/support',  DATE '2025-01-01', DATE '2027-12-31');
INSERT INTO VENDOR (vendor_id, vendor_name, contact_person, email, country, support_url, contract_start, contract_end)
VALUES (2, 'Microsoft',  'Jane Wilson',   'edu@microsoft.com',    'USA', 'https://support.microsoft.com',  DATE '2025-06-01', DATE '2027-05-31');
INSERT INTO VENDOR (vendor_id, vendor_name, contact_person, email, country, support_url, contract_start, contract_end)
VALUES (3, 'Adobe',      'Mark Lee',      'sales@adobe.com',      'USA', 'https://helpx.adobe.com',        DATE '2025-03-01', DATE '2026-12-31');
INSERT INTO VENDOR (vendor_id, vendor_name, contact_person, email, country, support_url, contract_start, contract_end)
VALUES (4, 'Autodesk',   'Sara Ahmed',    'edu@autodesk.com',     'USA', 'https://autodesk.com/support',   DATE '2025-01-01', DATE '2027-06-30');
INSERT INTO VENDOR (vendor_id, vendor_name, contact_person, email, country, support_url, contract_start, contract_end)
VALUES (5, 'IBM',        'Ali Hassan',    'support@ibm.com',      'USA', 'https://ibm.com/support',        DATE '2025-04-01', DATE '2027-03-31');

-- Departments
INSERT INTO DEPARTMENT (dept_id, university_id, dept_name, dept_code, floor_no, building_name, dept_head, annual_sw_budget)
VALUES (1, 1, 'Computer Science',       'CS',   2, 'Block A', 'Dr. Ahmad Raza',    500000.00);
INSERT INTO DEPARTMENT (dept_id, university_id, dept_name, dept_code, floor_no, building_name, dept_head, annual_sw_budget)
VALUES (2, 1, 'Electrical Engineering', 'EE',   1, 'Block B', 'Dr. Fatima Noor',   400000.00);
INSERT INTO DEPARTMENT (dept_id, university_id, dept_name, dept_code, floor_no, building_name, dept_head, annual_sw_budget)
VALUES (3, 1, 'Mechanical Engineering', 'ME',   3, 'Block C', 'Dr. Usman Tariq',   350000.00);
INSERT INTO DEPARTMENT (dept_id, university_id, dept_name, dept_code, floor_no, building_name, dept_head, annual_sw_budget)
VALUES (4, 1, 'Business Administration','BA',   1, 'Block D', 'Dr. Ayesha Malik',  200000.00);
INSERT INTO DEPARTMENT (dept_id, university_id, dept_name, dept_code, floor_no, building_name, dept_head, annual_sw_budget)
VALUES (5, 1, 'Mathematics',            'MATH', 2, 'Block A', 'Dr. Hassan Ali',    250000.00);

-- Software
INSERT INTO SOFTWARE (software_id, software_name, category, version, platform, requires_hardware, is_open_source, official_website)
VALUES (1, 'MATLAB',                   'Engineering',   'R2025a', 'Cross-platform', 1, 0, 'https://mathworks.com');
INSERT INTO SOFTWARE (software_id, software_name, category, version, platform, requires_hardware, is_open_source, official_website)
VALUES (2, 'Microsoft Office 365',     'Productivity',  '2025',   'Windows',        0, 0, 'https://office.com');
INSERT INTO SOFTWARE (software_id, software_name, category, version, platform, requires_hardware, is_open_source, official_website)
VALUES (3, 'Adobe Creative Cloud',     'Design',        '2025',   'Cross-platform', 1, 0, 'https://adobe.com');
INSERT INTO SOFTWARE (software_id, software_name, category, version, platform, requires_hardware, is_open_source, official_website)
VALUES (4, 'AutoCAD',                  'Engineering',   '2026',   'Windows',        1, 0, 'https://autodesk.com');
INSERT INTO SOFTWARE (software_id, software_name, category, version, platform, requires_hardware, is_open_source, official_website)
VALUES (5, 'SPSS Statistics',          'Analytics',     'v29',    'Cross-platform', 0, 0, 'https://ibm.com/spss');
INSERT INTO SOFTWARE (software_id, software_name, category, version, platform, requires_hardware, is_open_source, official_website)
VALUES (6, 'Visual Studio Enterprise', 'Development',   '2025',   'Windows',        0, 0, 'https://visualstudio.com');
INSERT INTO SOFTWARE (software_id, software_name, category, version, platform, requires_hardware, is_open_source, official_website)
VALUES (7, 'Tableau Desktop',          'Analytics',     '2025.1', 'Cross-platform', 0, 0, 'https://tableau.com');

-- Admin Users (password_hash is a placeholder — no real auth)
INSERT INTO ADMIN_USER (admin_id, dept_id, username, password_hash, full_name, email, role, is_active)
VALUES (1, NULL, 'superadmin', '$2b$10$placeholder_hash_superadmin', 'System Administrator', 'admin@uettaxila.edu.pk',      'SuperAdmin', 1);
INSERT INTO ADMIN_USER (admin_id, dept_id, username, password_hash, full_name, email, role, is_active)
VALUES (2, 1,    'cs_admin',   '$2b$10$placeholder_hash_cs_admin',   'Dr. Ahmad Raza',       'ahmad.raza@uettaxila.edu.pk', 'DeptAdmin',  1);
INSERT INTO ADMIN_USER (admin_id, dept_id, username, password_hash, full_name, email, role, is_active)
VALUES (3, 2,    'ee_admin',   '$2b$10$placeholder_hash_ee_admin',   'Dr. Fatima Noor',      'fatima.noor@uettaxila.edu.pk','DeptAdmin',  1);
INSERT INTO ADMIN_USER (admin_id, dept_id, username, password_hash, full_name, email, role, is_active)
VALUES (4, 5,    'math_viewer','$2b$10$placeholder_hash_viewer',     'Hassan Ali',           'hassan.ali@uettaxila.edu.pk', 'Viewer',     1);

-- End Users
INSERT INTO END_USER (user_id, dept_id, full_name, email, designation, employee_id, is_active)
VALUES (1, 1, 'Dr. Bilal Mahmood',  'bilal.m@uettaxila.edu.pk',  'Faculty',  'FAC-CS-001',  1);
INSERT INTO END_USER (user_id, dept_id, full_name, email, designation, employee_id, is_active)
VALUES (2, 1, 'Sara Khan',          'sara.k@uettaxila.edu.pk',   'Student',  'STU-CS-042',  1);
INSERT INTO END_USER (user_id, dept_id, full_name, email, designation, employee_id, is_active)
VALUES (3, 2, 'Prof. Zain Ul Abdin','zain.a@uettaxila.edu.pk',   'Faculty',  'FAC-EE-003',  1);
INSERT INTO END_USER (user_id, dept_id, full_name, email, designation, employee_id, is_active)
VALUES (4, 3, 'Usman Ghani',        'usman.g@uettaxila.edu.pk',  'LabTech',  'LT-ME-001',   1);
INSERT INTO END_USER (user_id, dept_id, full_name, email, designation, employee_id, is_active)
VALUES (5, 5, 'Fatima Zahra',        'fatima.z@uettaxila.edu.pk', 'Staff',    'STF-MATH-002', 1);

-- Hardware
INSERT INTO HARDWARE (hardware_id, dept_id, hardware_name, hardware_type, serial_no, model, manufacturer, purchase_date, warranty_expiry, ip_address, mac_address, ram_gb, storage_gb, cpu_cores, has_gpu, status)
VALUES (1, 1, 'CS Lab Server',     'Server',      'SRV-CS-001',  'PowerEdge R750',  'Dell',   DATE '2024-06-15', DATE '2027-06-15', '192.168.1.10', 'AA:BB:CC:11:22:33', 64,  2000, 32, 1, 'Active');
INSERT INTO HARDWARE (hardware_id, dept_id, hardware_name, hardware_type, serial_no, model, manufacturer, purchase_date, warranty_expiry, ip_address, mac_address, ram_gb, storage_gb, cpu_cores, has_gpu, status)
VALUES (2, 2, 'EE Workstation 1',  'Workstation', 'WRK-EE-001',  'Precision 5860',  'Dell',   DATE '2024-09-01', DATE '2027-09-01', '192.168.1.20', 'AA:BB:CC:44:55:66', 32,  1000, 16, 1, 'Active');
INSERT INTO HARDWARE (hardware_id, dept_id, hardware_name, hardware_type, serial_no, model, manufacturer, purchase_date, warranty_expiry, ip_address, mac_address, ram_gb, storage_gb, cpu_cores, has_gpu, status)
VALUES (3, 1, 'GPU Node 1',        'GPU_Node',    'GPU-CS-001',  'DGX Station A100','NVIDIA', DATE '2025-01-10', DATE '2028-01-10', '192.168.1.30', 'AA:BB:CC:77:88:99', 128, 4000, 64, 1, 'Active');
INSERT INTO HARDWARE (hardware_id, dept_id, hardware_name, hardware_type, serial_no, model, manufacturer, purchase_date, warranty_expiry, ip_address, mac_address, ram_gb, storage_gb, cpu_cores, has_gpu, status)
VALUES (4, 1, 'CS Lab PC 01',      'Workstation', 'WRK-CS-001',  'OptiPlex 7090',   'Dell',   DATE '2023-03-20', DATE '2026-03-20', '192.168.1.40', 'AA:BB:CC:AA:BB:CC', 16,  512,  8,  0, 'Active');
INSERT INTO HARDWARE (hardware_id, dept_id, hardware_name, hardware_type, serial_no, model, manufacturer, purchase_date, warranty_expiry, ip_address, mac_address, ram_gb, storage_gb, cpu_cores, has_gpu, status)
VALUES (5, 5, 'Math Dept Server',  'Server',      'SRV-MATH-001','ProLiant DL380',  'HP',     DATE '2024-11-01', DATE '2027-11-01', '192.168.1.50', 'AA:BB:CC:DD:EE:FF', 32,  1000, 16, 0, 'Active');

-- Licenses
INSERT INTO LICENSE (license_id, software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
VALUES (1,  1, 'MAT-2026-A1B2-C3D4',  DATE '2027-03-15', 'Active',  1, 'Academic',     50,  DATE '2026-01-01', 150.00, 1);
INSERT INTO LICENSE (license_id, software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
VALUES (2,  1, 'MAT-2025-E5F6-G7H8',  DATE '2025-12-01', 'Expired', 1, 'Academic',     30,  DATE '2024-12-01', 150.00, 0);
INSERT INTO LICENSE (license_id, software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
VALUES (3,  2, 'O365-UNIV-X9Y0-Z1A2', DATE '2027-08-20', 'Active',  2, 'Volume',       200, DATE '2025-08-20', 12.00,  1);
INSERT INTO LICENSE (license_id, software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
VALUES (4,  2, 'O365-UNIV-B3C4-D5E6', DATE '2027-08-20', 'Active',  2, 'Volume',       200, DATE '2025-08-20', 12.00,  1);
INSERT INTO LICENSE (license_id, software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
VALUES (5,  3, 'ADBE-CC-F7G8-H9I0',   DATE '2026-11-30', 'Active',  3, 'Subscription', 25,  DATE '2025-12-01', 55.00,  1);
INSERT INTO LICENSE (license_id, software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
VALUES (6,  4, 'ACAD-2026-J1K2-L3M4', DATE '2027-01-10', 'Active',  4, 'Academic',     40,  DATE '2026-01-10', 100.00, 1);
INSERT INTO LICENSE (license_id, software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
VALUES (7,  4, 'ACAD-2024-N5O6-P7Q8', DATE '2025-06-30', 'Expired', 4, 'Academic',     40,  DATE '2024-01-10', 100.00, 0);
INSERT INTO LICENSE (license_id, software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
VALUES (8,  5, 'SPSS-STAT-R9S0-T1U2', DATE '2027-05-01', 'Active',  5, 'Academic',     30,  DATE '2026-05-01', 80.00,  0);
INSERT INTO LICENSE (license_id, software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
VALUES (9,  6, 'VS-ENT-V3W4-X5Y6',    DATE '2027-09-15', 'Active',  2, 'Volume',       100, DATE '2025-09-15', 45.00,  1);
INSERT INTO LICENSE (license_id, software_id, license_key, expiry_date, status, vendor_id, license_type, seats_allowed, purchase_date, cost_per_seat, auto_renew)
VALUES (10, 7, 'TAB-DSK-Z7A8-B9C0',   DATE '2026-12-31', 'Active',  NULL, 'Subscription', 15, DATE '2026-01-01', 70.00, 0);

-- Allocations
INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
VALUES (1,  1,  1, DATE '2026-01-15', 1, 15, DATE '2027-03-15', 'Active');
INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
VALUES (2,  3,  1, DATE '2026-01-15', 1, 50, DATE '2027-08-20', 'Active');
INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
VALUES (3,  9,  1, DATE '2026-02-01', 2, 30, DATE '2027-09-15', 'Active');
INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
VALUES (4,  6,  2, DATE '2026-01-20', 3, 10, DATE '2027-01-10', 'Active');
INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
VALUES (5,  4,  2, DATE '2026-01-20', 3, 40, DATE '2027-08-20', 'Active');
INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
VALUES (6,  2,  3, DATE '2026-03-10', 1, 10, DATE '2025-12-01', 'Expired');
INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
VALUES (7,  7,  3, DATE '2026-03-10', 1, 10, DATE '2025-06-30', 'Expired');
INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
VALUES (8,  10, 4, DATE '2026-04-01', 1, 5,  DATE '2026-12-31', 'Active');
INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
VALUES (9,  8,  5, DATE '2026-02-15', 4, 10, DATE '2027-05-01', 'Active');
INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
VALUES (10, 5,  1, DATE '2026-05-01', 2, 10, DATE '2026-11-30', 'Active');

-- Vendor Platforms
INSERT INTO VENDOR_PLATFORM (vp_id, vendor_id, platform) VALUES (1, 1, 'Windows');
INSERT INTO VENDOR_PLATFORM (vp_id, vendor_id, platform) VALUES (2, 1, 'Linux');
INSERT INTO VENDOR_PLATFORM (vp_id, vendor_id, platform) VALUES (3, 1, 'macOS');
INSERT INTO VENDOR_PLATFORM (vp_id, vendor_id, platform) VALUES (4, 2, 'Windows');
INSERT INTO VENDOR_PLATFORM (vp_id, vendor_id, platform) VALUES (5, 3, 'Windows');

-- Software OS Support
INSERT INTO SOFTWARE_OS (so_id, software_id, os_name) VALUES (1, 1, 'Windows 10/11');
INSERT INTO SOFTWARE_OS (so_id, software_id, os_name) VALUES (2, 1, 'Ubuntu 22.04');
INSERT INTO SOFTWARE_OS (so_id, software_id, os_name) VALUES (3, 2, 'Windows 10/11');
INSERT INTO SOFTWARE_OS (so_id, software_id, os_name) VALUES (4, 3, 'Windows 10/11');
INSERT INTO SOFTWARE_OS (so_id, software_id, os_name) VALUES (5, 4, 'Windows 10/11');

-- Department Contacts
INSERT INTO DEPT_CONTACT (contact_id, dept_id, email, contact_type) VALUES (1, 1, 'cs.office@uettaxila.edu.pk',   'Primary');
INSERT INTO DEPT_CONTACT (contact_id, dept_id, email, contact_type) VALUES (2, 1, 'cs.lab@uettaxila.edu.pk',      'Secondary');
INSERT INTO DEPT_CONTACT (contact_id, dept_id, email, contact_type) VALUES (3, 2, 'ee.office@uettaxila.edu.pk',   'Primary');
INSERT INTO DEPT_CONTACT (contact_id, dept_id, email, contact_type) VALUES (4, 3, 'me.office@uettaxila.edu.pk',   'Primary');
INSERT INTO DEPT_CONTACT (contact_id, dept_id, email, contact_type) VALUES (5, 5, 'math.office@uettaxila.edu.pk', 'Primary');

-- SW-HW Requirements
INSERT INTO SW_HW_REQUIREMENT (req_id, software_id, hardware_id, min_ram_gb, min_storage_gb, min_cpu_cores, gpu_required, notes)
VALUES (1, 1, 4, 8,  20,  4, 0, 'MATLAB base install; GPU needed for Parallel Computing Toolbox');
INSERT INTO SW_HW_REQUIREMENT (req_id, software_id, hardware_id, min_ram_gb, min_storage_gb, min_cpu_cores, gpu_required, notes)
VALUES (2, 4, 2, 16, 50,  8, 1, 'AutoCAD 3D rendering requires dedicated GPU');
INSERT INTO SW_HW_REQUIREMENT (req_id, software_id, hardware_id, min_ram_gb, min_storage_gb, min_cpu_cores, gpu_required, notes)
VALUES (3, 3, 4, 8,  30,  4, 0, 'Adobe CC basic suite — Premiere Pro needs GPU for rendering');

-- License Usage
INSERT INTO LICENSE_USAGE (usage_id, alloc_id, user_id, hardware_id, activation_date, last_used, status, machine_fingerprint, activation_method)
VALUES (1, 1, 1, 4,    DATE '2026-01-16', DATE '2026-06-01', 'Active',  'FP-CS-PC01-A1B2C3',  'Online');
INSERT INTO LICENSE_USAGE (usage_id, alloc_id, user_id, hardware_id, activation_date, last_used, status, machine_fingerprint, activation_method)
VALUES (2, 1, 2, 3,    DATE '2026-01-20', DATE '2026-05-28', 'Active',  'FP-CS-GPU1-D4E5F6',  'Online');
INSERT INTO LICENSE_USAGE (usage_id, alloc_id, user_id, hardware_id, activation_date, last_used, status, machine_fingerprint, activation_method)
VALUES (3, 4, 3, 2,    DATE '2026-01-21', DATE '2026-05-30', 'Active',  'FP-EE-WRK1-G7H8I9',  'KeyFile');
INSERT INTO LICENSE_USAGE (usage_id, alloc_id, user_id, hardware_id, activation_date, last_used, status, machine_fingerprint, activation_method)
VALUES (4, 6, 4, NULL, DATE '2026-03-11', DATE '2026-03-15', 'Revoked', 'FP-ME-PC01-J0K1L2',  'Offline');

-- Audit Log
INSERT INTO AUDIT_LOG (log_id, admin_id, action_type, entity_affected, entity_id, old_value, new_value, log_timestamp, ip_address)
VALUES (1, 1, 'ADD',      'DEPARTMENT',    1, NULL,     'Computer Science',         TO_TIMESTAMP('2026-01-10 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), '192.168.1.100');
INSERT INTO AUDIT_LOG (log_id, admin_id, action_type, entity_affected, entity_id, old_value, new_value, log_timestamp, ip_address)
VALUES (2, 1, 'ADD',      'LICENSE',       1, NULL,     'MAT-2026-A1B2-C3D4',      TO_TIMESTAMP('2026-01-14 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), '192.168.1.100');
INSERT INTO AUDIT_LOG (log_id, admin_id, action_type, entity_affected, entity_id, old_value, new_value, log_timestamp, ip_address)
VALUES (3, 1, 'ACTIVATE', 'ALLOCATION',    1, NULL,     'MATLAB -> CS (15 seats)',  TO_TIMESTAMP('2026-01-15 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '192.168.1.100');
INSERT INTO AUDIT_LOG (log_id, admin_id, action_type, entity_affected, entity_id, old_value, new_value, log_timestamp, ip_address)
VALUES (4, 2, 'ADD',      'END_USER',      2, NULL,     'Sara Khan (Student)',      TO_TIMESTAMP('2026-01-18 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), '192.168.1.101');
INSERT INTO AUDIT_LOG (log_id, admin_id, action_type, entity_affected, entity_id, old_value, new_value, log_timestamp, ip_address)
VALUES (5, 1, 'REVOKE',   'LICENSE_USAGE', 4, 'Active', 'Revoked (license expired)',TO_TIMESTAMP('2026-03-15 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), '192.168.1.100');

-- Notifications
INSERT INTO NOTIFICATION (notif_id, admin_id, license_id, notif_type, message, sent_at, is_read, channel)
VALUES (1, 1, 2,    'ExpiryWarning', 'MATLAB license MAT-2025 expired on 2025-12-01.',       TO_TIMESTAMP('2025-11-15 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1, 'Email');
INSERT INTO NOTIFICATION (notif_id, admin_id, license_id, notif_type, message, sent_at, is_read, channel)
VALUES (2, 1, 7,    'ExpiryWarning', 'AutoCAD license ACAD-2024 expired on 2025-06-30.',     TO_TIMESTAMP('2025-06-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1, 'Dashboard');
INSERT INTO NOTIFICATION (notif_id, admin_id, license_id, notif_type, message, sent_at, is_read, channel)
VALUES (3, 2, 5,    'ExpiryWarning', 'Adobe CC license expiring on 2026-11-30. Renew soon.', TO_TIMESTAMP('2026-05-30 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0, 'Email');
INSERT INTO NOTIFICATION (notif_id, admin_id, license_id, notif_type, message, sent_at, is_read, channel)
VALUES (4, 1, NULL, 'SystemAlert',   'Database backup completed successfully.',               TO_TIMESTAMP('2026-06-01 02:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0, 'Dashboard');

-- Renewal Requests
INSERT INTO RENEWAL_REQUEST (req_id, license_id, requested_by, requested_date, required_by_date, justification, status, approved_by, approved_date, new_cost_estimate)
VALUES (1, 2, 2, DATE '2025-11-20', DATE '2026-01-01', 'MATLAB license expired. CS dept needs renewal for spring semester.', 'Completed', 1, DATE '2025-11-25', 4500.00);
INSERT INTO RENEWAL_REQUEST (req_id, license_id, requested_by, requested_date, required_by_date, justification, status, approved_by, approved_date, new_cost_estimate)
VALUES (2, 7, 1, DATE '2025-06-15', DATE '2025-07-01', 'AutoCAD license for ME dept expired. Requesting renewal.',          'Rejected',  1, DATE '2025-06-20', 4000.00);
INSERT INTO RENEWAL_REQUEST (req_id, license_id, requested_by, requested_date, required_by_date, justification, status, approved_by, approved_date, new_cost_estimate)
VALUES (3, 5, 2, DATE '2026-05-30', DATE '2026-11-01', 'Adobe CC nearing expiry. Need for design coursework.',              'Pending',   NULL, NULL,       1375.00);

COMMIT;


-- ============================================================================
-- SECTION 2B: RESET SEQUENCES (advance past seed data IDs)
-- ============================================================================
-- After seeding with explicit IDs, reset sequences so NEXTVAL returns > max seed ID

DECLARE
    PROCEDURE reset_seq(p_seq_name VARCHAR2, p_table VARCHAR2, p_col VARCHAR2) IS
        v_max NUMBER;
        v_curr NUMBER;
        v_diff NUMBER;
    BEGIN
        EXECUTE IMMEDIATE 'SELECT NVL(MAX(' || p_col || '), 0) FROM ' || p_table INTO v_max;
        EXECUTE IMMEDIATE 'SELECT ' || p_seq_name || '.NEXTVAL FROM DUAL' INTO v_curr;
        v_diff := v_max - v_curr;
        IF v_diff > 0 THEN
            EXECUTE IMMEDIATE 'ALTER SEQUENCE ' || p_seq_name || ' INCREMENT BY ' || v_diff;
            EXECUTE IMMEDIATE 'SELECT ' || p_seq_name || '.NEXTVAL FROM DUAL' INTO v_curr;
            EXECUTE IMMEDIATE 'ALTER SEQUENCE ' || p_seq_name || ' INCREMENT BY 1';
        END IF;
    END;
BEGIN
    reset_seq('SEQ_UNIVERSITY',        'UNIVERSITY',        'university_id');
    reset_seq('SEQ_DEPARTMENT',        'DEPARTMENT',        'dept_id');
    reset_seq('SEQ_SOFTWARE',          'SOFTWARE',          'software_id');
    reset_seq('SEQ_VENDOR',            'VENDOR',            'vendor_id');
    reset_seq('SEQ_ADMIN_USER',        'ADMIN_USER',        'admin_id');
    reset_seq('SEQ_LICENSE',           'LICENSE',           'license_id');
    reset_seq('SEQ_ALLOCATION',        'ALLOCATION',        'alloc_id');
    reset_seq('SEQ_VENDOR_PLATFORM',   'VENDOR_PLATFORM',   'vp_id');
    reset_seq('SEQ_SOFTWARE_OS',       'SOFTWARE_OS',       'so_id');
    reset_seq('SEQ_DEPT_CONTACT',      'DEPT_CONTACT',      'contact_id');
    reset_seq('SEQ_END_USER',          'END_USER',          'user_id');
    reset_seq('SEQ_HARDWARE',          'HARDWARE',          'hardware_id');
    reset_seq('SEQ_SW_HW_REQUIREMENT', 'SW_HW_REQUIREMENT', 'req_id');
    reset_seq('SEQ_LICENSE_USAGE',     'LICENSE_USAGE',     'usage_id');
    reset_seq('SEQ_AUDIT_LOG',         'AUDIT_LOG',         'log_id');
    reset_seq('SEQ_NOTIFICATION',      'NOTIFICATION',      'notif_id');
    reset_seq('SEQ_RENEWAL_REQUEST',   'RENEWAL_REQUEST',   'req_id');
END;
/


-- ============================================================================
-- SECTION 3: ORACLE VIEW — V_LICENSE_SUMMARY
-- ============================================================================

CREATE OR REPLACE VIEW V_LICENSE_SUMMARY AS
SELECT
    l.license_id,
    s.software_name,
    v.vendor_name,
    l.license_key,
    l.expiry_date,
    l.status,
    l.seats_allowed,
    -- Derived attribute: seats_used (computed via subquery, NOT stored)
    COALESCE((SELECT SUM(a.allocated_seats)
              FROM ALLOCATION a
              WHERE a.license_id = l.license_id
                AND a.status = 'Active'), 0) AS seats_used,
    -- Derived attribute: total_cost (computed, NOT stored)
    ROUND(l.seats_allowed * COALESCE(l.cost_per_seat, 0), 2) AS total_cost
FROM LICENSE l
INNER JOIN SOFTWARE s ON l.software_id = s.software_id
LEFT  JOIN VENDOR v   ON l.vendor_id   = v.vendor_id;


-- ============================================================================
-- SECTION 4: ORACLE TRIGGER — Audit Logging on LICENSE INSERT
-- ============================================================================

CREATE OR REPLACE TRIGGER TRG_LICENSE_AUDIT_LOG
AFTER INSERT ON LICENSE
FOR EACH ROW
BEGIN
    INSERT INTO AUDIT_LOG (log_id, admin_id, action_type, entity_affected, entity_id, old_value, new_value, ip_address)
    VALUES (SEQ_AUDIT_LOG.NEXTVAL, NULL, 'ADD', 'LICENSE', :NEW.license_id, NULL,
            'License Key: ' || :NEW.license_key || ' | Software ID: ' || :NEW.software_id,
            '127.0.0.1');
END;
/


-- ============================================================================
-- SECTION 5: STORED PROCEDURES (8 Total)
-- ============================================================================

-- --------------------------------------------------------------------------
-- SP1: sp_AllocateLicense
-- Purpose: Allocates a license to a department with seat validation.
--          Checks if enough seats are available before allocation.
--          Logs the action in AUDIT_LOG automatically.
-- Parameters:
--   p_license_id   - The license to allocate
--   p_dept_id      - Target department
--   p_admin_id     - Admin performing the allocation
--   p_seats        - Number of seats to allocate
--   p_cursor       - OUT: result cursor
-- --------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_AllocateLicense(
    p_license_id  IN NUMBER,
    p_dept_id     IN NUMBER,
    p_admin_id    IN NUMBER,
    p_seats       IN NUMBER,
    p_cursor      OUT SYS_REFCURSOR
)
IS
    v_seats_allowed  NUMBER;
    v_seats_used     NUMBER;
    v_seats_available NUMBER;
    v_expiry         DATE;
    v_alloc_id       NUMBER;
    v_software_name  VARCHAR2(100);
BEGIN
    -- Get license details
    SELECT l.seats_allowed, l.expiry_date, s.software_name
    INTO v_seats_allowed, v_expiry, v_software_name
    FROM LICENSE l
    INNER JOIN SOFTWARE s ON l.software_id = s.software_id
    WHERE l.license_id = p_license_id;

    -- Calculate seats already used (derived attribute — computed, not stored)
    SELECT COALESCE(SUM(allocated_seats), 0)
    INTO v_seats_used
    FROM ALLOCATION
    WHERE license_id = p_license_id AND status = 'Active';

    v_seats_available := v_seats_allowed - v_seats_used;

    -- Validate: enough seats available?
    IF p_seats > v_seats_available THEN
        RAISE_APPLICATION_ERROR(-20001, 'ERROR: Not enough seats available for this license.');
    END IF;

    -- Insert the allocation
    INSERT INTO ALLOCATION (alloc_id, license_id, dept_id, allocation_date, allocated_by, allocated_seats, expiry_date, status)
    VALUES (SEQ_ALLOCATION.NEXTVAL, p_license_id, p_dept_id, SYSDATE, p_admin_id, p_seats, v_expiry, 'Active');

    v_alloc_id := SEQ_ALLOCATION.CURRVAL;

    -- Log in AUDIT_LOG
    INSERT INTO AUDIT_LOG (log_id, admin_id, action_type, entity_affected, entity_id, old_value, new_value, ip_address)
    VALUES (SEQ_AUDIT_LOG.NEXTVAL, p_admin_id, 'ACTIVATE', 'ALLOCATION', v_alloc_id, NULL,
            v_software_name || ' -> Dept ' || p_dept_id || ' (' || p_seats || ' seats)',
            '127.0.0.1');

    COMMIT;

    OPEN p_cursor FOR
        SELECT v_alloc_id AS alloc_id, 'License allocated successfully.' AS message FROM DUAL;
END;
/


-- --------------------------------------------------------------------------
-- SP2: sp_RevokeLicenseAllocation
-- Purpose: Revokes an active allocation and logs the action.
-- Parameters:
--   p_alloc_id  - The allocation to revoke
--   p_admin_id  - Admin performing the revocation
--   p_cursor    - OUT: result cursor
-- --------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_RevokeLicenseAllocation(
    p_alloc_id  IN NUMBER,
    p_admin_id  IN NUMBER,
    p_cursor    OUT SYS_REFCURSOR
)
IS
    v_old_status VARCHAR2(20);
BEGIN
    -- Get current status
    BEGIN
        SELECT status INTO v_old_status
        FROM ALLOCATION
        WHERE alloc_id = p_alloc_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20001, 'ERROR: Allocation not found.');
    END;

    IF v_old_status != 'Active' THEN
        RAISE_APPLICATION_ERROR(-20001, 'ERROR: Only Active allocations can be revoked.');
    END IF;

    -- Revoke the allocation
    UPDATE ALLOCATION
    SET status = 'Revoked'
    WHERE alloc_id = p_alloc_id;

    -- Revoke all related license usage records
    UPDATE LICENSE_USAGE
    SET status = 'Revoked'
    WHERE alloc_id = p_alloc_id AND status = 'Active';

    -- Log in AUDIT_LOG
    INSERT INTO AUDIT_LOG (log_id, admin_id, action_type, entity_affected, entity_id, old_value, new_value, ip_address)
    VALUES (SEQ_AUDIT_LOG.NEXTVAL, p_admin_id, 'REVOKE', 'ALLOCATION', p_alloc_id, 'Active', 'Revoked', '127.0.0.1');

    COMMIT;

    OPEN p_cursor FOR
        SELECT 'Allocation revoked successfully.' AS message FROM DUAL;
END;
/


-- --------------------------------------------------------------------------
-- SP3: sp_GetDashboard
-- Purpose: Returns the full allocation dashboard with multi-table JOINs
--          and derived attributes (total_cost, seats_used).
--          Equivalent to the main dashboard query.
-- --------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_GetDashboard(
    p_cursor OUT SYS_REFCURSOR
)
IS
BEGIN
    OPEN p_cursor FOR
        SELECT a.alloc_id,
               d.dept_name                       AS department,
               d.dept_code,
               s.software_name                   AS software,
               s.category,
               l.license_key,
               l.expiry_date,
               l.status                          AS license_status,
               a.status                          AS alloc_status,
               a.allocated_seats,
               l.seats_allowed,
               l.license_type,
               v.vendor_name,
               a.allocation_date                 AS allocated_on,
               -- Derived attribute: total cost (computed, NOT stored)
               ROUND(l.seats_allowed * COALESCE(l.cost_per_seat, 0), 2) AS total_cost
        FROM   ALLOCATION  a
        INNER JOIN LICENSE    l ON a.license_id  = l.license_id
        INNER JOIN SOFTWARE   s ON l.software_id = s.software_id
        INNER JOIN DEPARTMENT d ON a.dept_id     = d.dept_id
        LEFT  JOIN VENDOR     v ON l.vendor_id   = v.vendor_id
        ORDER BY a.allocation_date DESC, a.alloc_id DESC;
END;
/


-- --------------------------------------------------------------------------
-- SP4: sp_GetLicenseDetails
-- Purpose: Returns all license details with derived seats_used column
--          computed via a correlated subquery (NOT stored).
-- --------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_GetLicenseDetails(
    p_cursor OUT SYS_REFCURSOR
)
IS
BEGIN
    OPEN p_cursor FOR
        SELECT l.license_id, l.license_key, l.expiry_date, l.status,
               l.license_type, l.seats_allowed, l.purchase_date,
               l.cost_per_seat, l.auto_renew,
               s.software_name, s.category,
               v.vendor_name,
               -- Derived attribute: seats used (computed via subquery, NOT stored)
               COALESCE((SELECT SUM(a.allocated_seats)
                         FROM ALLOCATION a
                         WHERE a.license_id = l.license_id
                           AND a.status = 'Active'), 0) AS seats_used,
               -- Derived attribute: total cost
               ROUND(l.seats_allowed * COALESCE(l.cost_per_seat, 0), 2) AS total_cost
        FROM LICENSE l
        INNER JOIN SOFTWARE s ON l.software_id = s.software_id
        LEFT  JOIN VENDOR v   ON l.vendor_id   = v.vendor_id
        ORDER BY s.software_name, l.license_id;
END;
/


-- --------------------------------------------------------------------------
-- SP5: sp_SubmitRenewalRequest
-- Purpose: Submits a renewal request for a license and creates
--          a notification for the super admin.
-- Parameters:
--   p_license_id      - License to renew
--   p_admin_id        - Admin submitting the request
--   p_required_by     - Date by which renewal is needed
--   p_justification   - Reason for renewal
--   p_cost_estimate   - Estimated cost of renewal
--   p_cursor          - OUT: result cursor
-- --------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_SubmitRenewalRequest(
    p_license_id    IN NUMBER,
    p_admin_id      IN NUMBER,
    p_required_by   IN DATE,
    p_justification IN CLOB,
    p_cost_estimate IN NUMBER,
    p_cursor        OUT SYS_REFCURSOR
)
IS
    v_req_id      NUMBER;
    v_license_key VARCHAR2(50);
BEGIN
    -- Get license key for the notification message
    SELECT license_key INTO v_license_key
    FROM LICENSE
    WHERE license_id = p_license_id;

    -- Insert the renewal request
    INSERT INTO RENEWAL_REQUEST (req_id, license_id, requested_by, required_by_date, justification, new_cost_estimate)
    VALUES (SEQ_RENEWAL_REQUEST.NEXTVAL, p_license_id, p_admin_id, p_required_by, p_justification, p_cost_estimate);

    v_req_id := SEQ_RENEWAL_REQUEST.CURRVAL;

    -- Create a notification for the super admin (admin_id = 1)
    INSERT INTO NOTIFICATION (notif_id, admin_id, license_id, notif_type, message, channel)
    VALUES (SEQ_NOTIFICATION.NEXTVAL, 1, p_license_id, 'ExpiryWarning',
            'Renewal request submitted for license ' || v_license_key || '. Review required.',
            'Dashboard');

    -- Log in AUDIT_LOG
    INSERT INTO AUDIT_LOG (log_id, admin_id, action_type, entity_affected, entity_id, old_value, new_value, ip_address)
    VALUES (SEQ_AUDIT_LOG.NEXTVAL, p_admin_id, 'ADD', 'RENEWAL_REQUEST', v_req_id, NULL,
            'Renewal for ' || v_license_key, '127.0.0.1');

    COMMIT;

    OPEN p_cursor FOR
        SELECT v_req_id AS req_id, 'Renewal request submitted successfully.' AS message FROM DUAL;
END;
/


-- --------------------------------------------------------------------------
-- SP6: sp_ApproveRenewalRequest
-- Purpose: Approves or rejects a renewal request and notifies the requester.
-- Parameters:
--   p_req_id     - The renewal request ID
--   p_admin_id   - Admin approving/rejecting
--   p_decision   - 'Approved' or 'Rejected'
--   p_cursor     - OUT: result cursor
-- --------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_ApproveRenewalRequest(
    p_req_id    IN NUMBER,
    p_admin_id  IN NUMBER,
    p_decision  IN VARCHAR2,
    p_cursor    OUT SYS_REFCURSOR
)
IS
    v_requested_by NUMBER;
    v_license_id   NUMBER;
BEGIN
    -- Validate decision
    IF p_decision NOT IN ('Approved', 'Rejected') THEN
        RAISE_APPLICATION_ERROR(-20001, 'ERROR: Decision must be Approved or Rejected.');
    END IF;

    -- Get request details
    SELECT requested_by, license_id
    INTO v_requested_by, v_license_id
    FROM RENEWAL_REQUEST
    WHERE req_id = p_req_id;

    -- Update the request
    UPDATE RENEWAL_REQUEST
    SET status = p_decision,
        approved_by = p_admin_id,
        approved_date = SYSDATE
    WHERE req_id = p_req_id;

    -- Notify the requester
    INSERT INTO NOTIFICATION (notif_id, admin_id, license_id, notif_type, message, channel)
    VALUES (SEQ_NOTIFICATION.NEXTVAL, v_requested_by, v_license_id, 'SystemAlert',
            'Your renewal request #' || p_req_id || ' has been ' || p_decision || '.',
            'Dashboard');

    -- Log in AUDIT_LOG
    INSERT INTO AUDIT_LOG (log_id, admin_id, action_type, entity_affected, entity_id, old_value, new_value, ip_address)
    VALUES (SEQ_AUDIT_LOG.NEXTVAL, p_admin_id, 'UPDATE', 'RENEWAL_REQUEST', p_req_id, 'Pending', p_decision, '127.0.0.1');

    COMMIT;

    OPEN p_cursor FOR
        SELECT 'Renewal request ' || p_decision || ' successfully.' AS message FROM DUAL;
END;
/


-- --------------------------------------------------------------------------
-- SP7: sp_CheckExpiringLicenses
-- Purpose: Finds all licenses expiring within the next N days and
--          generates notifications for admins who haven't been notified yet.
-- Parameters:
--   p_days   - Number of days to look ahead (e.g., 30)
--   p_cursor - OUT: result cursor
-- --------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_CheckExpiringLicenses(
    p_days   IN NUMBER,
    p_cursor OUT SYS_REFCURSOR
)
IS
BEGIN
    -- Return expiring licenses with their allocation details
    OPEN p_cursor FOR
        SELECT l.license_id,
               s.software_name,
               l.license_key,
               l.expiry_date,
               (l.expiry_date - SYSDATE) AS days_remaining,
               l.seats_allowed,
               v.vendor_name,
               ROUND(l.seats_allowed * COALESCE(l.cost_per_seat, 0), 2) AS renewal_cost
        FROM LICENSE l
        INNER JOIN SOFTWARE s ON l.software_id = s.software_id
        LEFT  JOIN VENDOR v   ON l.vendor_id   = v.vendor_id
        WHERE l.status = 'Active'
          AND l.expiry_date BETWEEN SYSDATE AND (SYSDATE + p_days)
        ORDER BY l.expiry_date ASC;
END;
/


-- --------------------------------------------------------------------------
-- SP8: sp_GetDepartmentReport
-- Purpose: Generates a summary report for a specific department showing
--          all their allocations, users, and hardware.
-- NOTE: Oracle procedures return one cursor per OUT parameter.
--       This procedure returns 4 cursors for the 4 result sets.
-- Parameters:
--   p_dept_id  - Department to report on
--   p_cursor1  - OUT: Department info
--   p_cursor2  - OUT: Active allocations
--   p_cursor3  - OUT: Users in department
--   p_cursor4  - OUT: Hardware in department
-- --------------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE sp_GetDepartmentReport(
    p_dept_id  IN NUMBER,
    p_cursor1  OUT SYS_REFCURSOR,
    p_cursor2  OUT SYS_REFCURSOR,
    p_cursor3  OUT SYS_REFCURSOR,
    p_cursor4  OUT SYS_REFCURSOR
)
IS
BEGIN
    -- Department info
    OPEN p_cursor1 FOR
        SELECT d.dept_name, d.dept_code, d.dept_head, d.building_name,
               d.floor_no, d.annual_sw_budget, u.name AS university_name
        FROM DEPARTMENT d
        INNER JOIN UNIVERSITY u ON d.university_id = u.university_id
        WHERE d.dept_id = p_dept_id;

    -- Active allocations for this department
    OPEN p_cursor2 FOR
        SELECT s.software_name, l.license_key, l.license_type,
               a.allocated_seats, a.allocation_date, a.expiry_date, a.status,
               ROUND(a.allocated_seats * COALESCE(l.cost_per_seat, 0), 2) AS allocation_cost
        FROM ALLOCATION a
        INNER JOIN LICENSE l  ON a.license_id  = l.license_id
        INNER JOIN SOFTWARE s ON l.software_id = s.software_id
        WHERE a.dept_id = p_dept_id
        ORDER BY a.status, s.software_name;

    -- Users in this department
    OPEN p_cursor3 FOR
        SELECT full_name, email, designation, employee_id, is_active
        FROM END_USER
        WHERE dept_id = p_dept_id
        ORDER BY full_name;

    -- Hardware in this department
    OPEN p_cursor4 FOR
        SELECT hardware_name, hardware_type, model, manufacturer,
               ram_gb, storage_gb, cpu_cores, has_gpu, status
        FROM HARDWARE
        WHERE dept_id = p_dept_id
        ORDER BY hardware_name;
END;
/


-- ============================================================================
-- SECTION 6: EXAMPLE CALLS TO STORED PROCEDURES
-- ============================================================================

-- Example 1: Allocate MATLAB (license_id=1) to Math dept (dept_id=5),
--            by superadmin (admin_id=1), 8 seats
-- VARIABLE rc REFCURSOR;
-- EXEC sp_AllocateLicense(1, 5, 1, 8, :rc);
-- PRINT rc;

-- Example 2: Revoke allocation #8 (Tableau -> BA dept)
-- VARIABLE rc REFCURSOR;
-- EXEC sp_RevokeLicenseAllocation(8, 1, :rc);
-- PRINT rc;

-- Example 3: View full dashboard
-- VARIABLE rc REFCURSOR;
-- EXEC sp_GetDashboard(:rc);
-- PRINT rc;

-- Example 4: View all license details with computed seats_used
-- VARIABLE rc REFCURSOR;
-- EXEC sp_GetLicenseDetails(:rc);
-- PRINT rc;

-- Example 5: Submit a renewal request for Adobe CC (license_id=5)
-- VARIABLE rc REFCURSOR;
-- EXEC sp_SubmitRenewalRequest(5, 2, DATE '2026-11-01', 'Adobe CC expiring. Need for design courses.', 1375.00, :rc);
-- PRINT rc;

-- Example 6: Approve renewal request #3
-- VARIABLE rc REFCURSOR;
-- EXEC sp_ApproveRenewalRequest(3, 1, 'Approved', :rc);
-- PRINT rc;

-- Example 7: Check licenses expiring in the next 90 days
-- VARIABLE rc REFCURSOR;
-- EXEC sp_CheckExpiringLicenses(90, :rc);
-- PRINT rc;

-- Example 8: Generate report for Computer Science department
-- VARIABLE rc1 REFCURSOR;
-- VARIABLE rc2 REFCURSOR;
-- VARIABLE rc3 REFCURSOR;
-- VARIABLE rc4 REFCURSOR;
-- EXEC sp_GetDepartmentReport(1, :rc1, :rc2, :rc3, :rc4);
-- PRINT rc1;
-- PRINT rc2;
-- PRINT rc3;
-- PRINT rc4;
