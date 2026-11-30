-- ============================================================
--  UVTECH BIZ - Complete Database Recreation Script
--  Generated from source code analysis
--  WARNING: drops and recreates all tables (fresh setup only).
--  Existing DB with data? Use Database/migrate_password_hashing.sql instead.
--  Run this entire script in SQL Server Management Studio
-- ============================================================

USE master;
GO

-- Create Database
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'UVTECH_BIZ')
BEGIN
    CREATE DATABASE UVTECH_BIZ;
END
GO

USE UVTECH_BIZ;
GO

-- ============================================================
--  TABLES
-- ============================================================

-- 1. User Table
IF OBJECT_ID('dbo.[User]', 'U') IS NOT NULL DROP TABLE dbo.[User];
CREATE TABLE dbo.[User] (
    userid        INT           IDENTITY(1,1) PRIMARY KEY,
    username      VARCHAR(100)  NOT NULL,
    password      VARCHAR(64)   NOT NULL,  -- SHA-256 hash (uppercase hex)
    lastlogindate DATETIME      NULL,
    createddate   DATETIME      NULL DEFAULT GETDATE(),
    createdby     INT           NULL,
    updateddate   DATETIME      NULL,
    updatedby     INT           NULL
);
GO

-- 2. Customer Table
IF OBJECT_ID('dbo.Customer', 'U') IS NOT NULL DROP TABLE dbo.Customer;
CREATE TABLE dbo.Customer (
    customerid      INT           IDENTITY(1,1) PRIMARY KEY,
    customername    VARCHAR(255)  NOT NULL,
    customeraddress VARCHAR(500)  NULL,
    city            VARCHAR(100)  NULL,
    country         VARCHAR(100)  NULL,
    postcode        VARCHAR(20)   NULL,
    contactname1    VARCHAR(150)  NULL,
    contactphone1   VARCHAR(20)   NULL,
    contactname2    VARCHAR(150)  NULL,
    contactphone2   VARCHAR(20)   NULL,
    createddate     DATETIME      NULL DEFAULT GETDATE(),
    createdby       INT           NULL,
    updateddate     DATETIME      NULL,
    updatedby       INT           NULL
);
GO

-- 3. Supplier Table
IF OBJECT_ID('dbo.Supplier', 'U') IS NOT NULL DROP TABLE dbo.Supplier;
CREATE TABLE dbo.Supplier (
    supplierid      INT           IDENTITY(1,1) PRIMARY KEY,
    suppliername    VARCHAR(255)  NOT NULL,
    supplieraddress VARCHAR(500)  NULL,
    city            VARCHAR(100)  NULL,
    country         VARCHAR(100)  NULL,
    postcode        VARCHAR(20)   NULL,
    contactname1    VARCHAR(150)  NULL,
    contactphone1   BIGINT        NULL,
    contactname2    VARCHAR(150)  NULL,
    contactphone2   BIGINT        NULL,
    createddate     DATETIME      NULL DEFAULT GETDATE(),
    createdby       INT           NULL,
    updateddate     DATETIME      NULL,
    updatedby       INT           NULL
);
GO

-- 4. Item Table
IF OBJECT_ID('dbo.Item', 'U') IS NOT NULL DROP TABLE dbo.Item;
CREATE TABLE dbo.Item (
    itemid        INT             IDENTITY(1,1) PRIMARY KEY,
    itemcode      VARCHAR(50)     NULL,
    itemname      VARCHAR(255)    NOT NULL,
    itemgroup     VARCHAR(100)    NULL,
    purchasrprice DECIMAL(18,2)   NULL,
    saleprice     DECIMAL(18,2)   NULL,
    barcode       VARCHAR(100)    NULL,
    createddate   DATETIME        NULL DEFAULT GETDATE(),
    createdby     INT             NULL,
    updateddate   DATETIME        NULL,
    updatedby     INT             NULL
);
GO

-- 5. PurchaseInvoice Table
IF OBJECT_ID('dbo.PurchaseInvoiceDetail', 'U') IS NOT NULL DROP TABLE dbo.PurchaseInvoiceDetail;
IF OBJECT_ID('dbo.Purchaseinvoice', 'U') IS NOT NULL DROP TABLE dbo.Purchaseinvoice;
CREATE TABLE dbo.Purchaseinvoice (
    purchaseinvoiceid    INT           IDENTITY(1,1) PRIMARY KEY,
    supplierid           INT           NOT NULL REFERENCES dbo.Supplier(supplierid),
    supplieraddress      VARCHAR(500)  NULL,
    purchaseinvoiceno    VARCHAR(50)   NULL,
    purchaseinvoicedate  DATETIME      NOT NULL,
    supplierrference     VARCHAR(100)  NULL,
    notes                VARCHAR(500)  NULL,
    totalqty             DECIMAL(18,2) NULL,
    totalamount          DECIMAL(18,2) NULL,
    createddate          DATETIME      NULL DEFAULT GETDATE(),
    createdby            INT           NULL,
    updateddate          DATETIME      NULL,
    updatedby            INT           NULL
);
GO

-- 6. PurchaseInvoiceDetail Table
CREATE TABLE dbo.PurchaseInvoiceDetail (
    purchaseinvoicedetailid INT           IDENTITY(1,1) PRIMARY KEY,
    purchaseinvoiceid       INT           NOT NULL REFERENCES dbo.Purchaseinvoice(purchaseinvoiceid),
    itemid                  INT           NOT NULL REFERENCES dbo.Item(itemid),
    qty                     DECIMAL(18,2) NOT NULL,
    rate                    DECIMAL(18,2) NOT NULL,
    amount                  DECIMAL(18,2) NOT NULL,
    createdby               INT           NULL,
    updatedby               INT           NULL
);
GO

-- 7. SalesInvoice Table
IF OBJECT_ID('dbo.SalesInvoiceDetail', 'U') IS NOT NULL DROP TABLE dbo.SalesInvoiceDetail;
IF OBJECT_ID('dbo.SalesInvoice', 'U') IS NOT NULL DROP TABLE dbo.SalesInvoice;
CREATE TABLE dbo.SalesInvoice (
    salesinvoiceid    INT           IDENTITY(1,1) PRIMARY KEY,
    customerid        INT           NOT NULL REFERENCES dbo.Customer(customerid),
    customeraddress   VARCHAR(500)  NULL,
    salesinvoiceno    VARCHAR(50)   NULL,
    salesinvoicedate  DATETIME      NOT NULL,
    customerreference VARCHAR(100)  NULL,
    notes             VARCHAR(500)  NULL,
    totalqty          DECIMAL(18,2) NULL,
    totalamount       DECIMAL(18,2) NULL,
    createddate       DATETIME      NULL DEFAULT GETDATE(),
    createdby         INT           NULL,
    updateddate       DATETIME      NULL,
    updatedby         INT           NULL
);
GO

-- 8. SalesInvoiceDetail Table
CREATE TABLE dbo.SalesInvoiceDetail (
    salesinvoicedetailid INT           IDENTITY(1,1) PRIMARY KEY,
    salesinvoiceid       INT           NOT NULL REFERENCES dbo.SalesInvoice(salesinvoiceid),
    itemid               INT           NOT NULL REFERENCES dbo.Item(itemid),
    qty                  DECIMAL(18,2) NOT NULL,
    rate                 DECIMAL(18,2) NOT NULL,
    amount               DECIMAL(18,2) NOT NULL,
    createdby            INT           NULL,
    updatedby            INT           NULL
);
GO

-- 9. Payment Table
IF OBJECT_ID('dbo.Payment', 'U') IS NOT NULL DROP TABLE dbo.Payment;
CREATE TABLE dbo.Payment (
    paymentid    INT           IDENTITY(1,1) PRIMARY KEY,
    paymentno    VARCHAR(50)   NULL,
    paymentdate  DATETIME      NOT NULL,
    supplierid   INT           NOT NULL REFERENCES dbo.Supplier(supplierid),
    totalamount  DECIMAL(18,2) NOT NULL,
    createddate  DATETIME      NULL DEFAULT GETDATE(),
    createdby    INT           NULL,
    updateddate  DATETIME      NULL,
    updatedby    INT           NULL
);
GO

-- 10. Receipt Table
IF OBJECT_ID('dbo.Receipt', 'U') IS NOT NULL DROP TABLE dbo.Receipt;
CREATE TABLE dbo.Receipt (
    receiptid    INT           IDENTITY(1,1) PRIMARY KEY,
    receiptno    VARCHAR(50)   NULL,
    receiptdate  DATETIME      NOT NULL,
    customerid   INT           NOT NULL REFERENCES dbo.Customer(customerid),
    totalamount  DECIMAL(18,2) NOT NULL,
    createddate  DATETIME      NULL DEFAULT GETDATE(),
    createdby    INT           NULL,
    updateddate  DATETIME      NULL,
    updatedby    INT           NULL
);
GO

-- ============================================================
--  VIEWS
-- ============================================================

-- vw_payment
IF OBJECT_ID('dbo.vw_payment', 'V') IS NOT NULL DROP VIEW dbo.vw_payment;
GO
CREATE VIEW dbo.vw_payment AS
SELECT
    p.paymentid,
    p.paymentno,
    p.paymentdate,
    p.totalamount,
    p.createddate,
    p.createdby,
    p.updateddate,
    p.updatedby,
    s.suppliername
FROM dbo.Payment p
INNER JOIN dbo.Supplier s ON p.supplierid = s.supplierid;
GO

-- vw_receipt
IF OBJECT_ID('dbo.vw_receipt', 'V') IS NOT NULL DROP VIEW dbo.vw_receipt;
GO
CREATE VIEW dbo.vw_receipt AS
SELECT
    r.receiptid,
    r.receiptno,
    r.receiptdate,
    r.totalamount,
    r.createddate,
    r.createdby,
    r.updateddate,
    r.updatedby,
    c.customername
FROM dbo.Receipt r
INNER JOIN dbo.Customer c ON r.customerid = c.customerid;
GO

-- vw_purchaseinvoice
IF OBJECT_ID('dbo.vw_purchaseinvoice', 'V') IS NOT NULL DROP VIEW dbo.vw_purchaseinvoice;
GO
CREATE VIEW dbo.vw_purchaseinvoice AS
SELECT
    pi.purchaseinvoiceid,
    pi.purchaseinvoiceno,
    pi.purchaseinvoicedate,
    pi.supplieraddress,
    pi.supplierrference,
    pi.notes,
    pi.totalqty,
    pi.totalamount,
    pi.createddate,
    pi.createdby,
    pi.updateddate,
    pi.updatedby,
    s.suppliername
FROM dbo.Purchaseinvoice pi
INNER JOIN dbo.Supplier s ON pi.supplierid = s.supplierid;
GO

-- vw_purchaseinvoicedetail
IF OBJECT_ID('dbo.vw_purchaseinvoicedetail', 'V') IS NOT NULL DROP VIEW dbo.vw_purchaseinvoicedetail;
GO
CREATE VIEW dbo.vw_purchaseinvoicedetail AS
SELECT
    pd.purchaseinvoicedetailid,
    pd.purchaseinvoiceid,
    pd.qty,
    pd.rate,
    pd.amount,
    pd.createdby,
    pd.updatedby,
    i.itemid,
    i.itemname
FROM dbo.PurchaseInvoiceDetail pd
INNER JOIN dbo.Item i ON pd.itemid = i.itemid;
GO

-- vw_salesinvoice
IF OBJECT_ID('dbo.vw_salesinvoice', 'V') IS NOT NULL DROP VIEW dbo.vw_salesinvoice;
GO
CREATE VIEW dbo.vw_salesinvoice AS
SELECT
    si.salesinvoiceid,
    si.salesinvoiceno,
    si.salesinvoicedate,
    si.customeraddress,
    si.customerreference,
    si.notes,
    si.totalqty,
    si.totalamount,
    si.createddate,
    si.createdby,
    si.updateddate,
    si.updatedby,
    c.customername
FROM dbo.SalesInvoice si
INNER JOIN dbo.Customer c ON si.customerid = c.customerid;
GO

-- vw_salesinvoicedetail
IF OBJECT_ID('dbo.vw_salesinvoicedetail', 'V') IS NOT NULL DROP VIEW dbo.vw_salesinvoicedetail;
GO
CREATE VIEW dbo.vw_salesinvoicedetail AS
SELECT
    sd.salesinvoicedetailid,
    sd.salesinvoiceid,
    sd.qty,
    sd.rate,
    sd.amount,
    sd.createdby,
    sd.updatedby,
    i.itemid,
    i.itemname
FROM dbo.SalesInvoiceDetail sd
INNER JOIN dbo.Item i ON sd.itemid = i.itemid;
GO

-- ============================================================
--  STORED PROCEDURES
-- ============================================================

-- login_sp
IF OBJECT_ID('dbo.login_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.login_sp;
GO
CREATE PROCEDURE dbo.login_sp
    @Username VARCHAR(100),
    @Password VARCHAR(64)   -- hash sent by app
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @userid INT = 0;

    SELECT @userid = userid
    FROM dbo.[User]
    WHERE username = @Username
      AND password = @Password;

    IF @userid IS NULL SET @userid = 0;

    -- Update last login date
    IF @userid > 0
        UPDATE dbo.[User] SET lastlogindate = GETDATE() WHERE userid = @userid;

    SELECT @userid AS userid;
END
GO

-- user_sp
IF OBJECT_ID('dbo.user_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.user_sp;
GO
CREATE PROCEDURE dbo.user_sp
    @userid    INT,
    @username  VARCHAR(100),
    @password  VARCHAR(64) = NULL,   -- SHA-256 hash from app; NULL on edit = keep old password
    @createdby INT,
    @updatedby INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @userid = 0
    BEGIN
        INSERT INTO dbo.[User] (username, password, createddate, createdby)
        VALUES (@username, @password, GETDATE(), @createdby);

        SELECT SCOPE_IDENTITY() AS userid;
    END
    ELSE
    BEGIN
        UPDATE dbo.[User]
        SET username    = @username,
            password    = ISNULL(@password, password),
            updateddate = GETDATE(),
            updatedby   = @updatedby
        WHERE userid = @userid;

        SELECT @userid AS userid;
    END
END
GO

-- customer_sp
IF OBJECT_ID('dbo.customer_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.customer_sp;
GO
CREATE PROCEDURE dbo.customer_sp
    @customerid      INT,
    @customername    VARCHAR(255),
    @customeraddress VARCHAR(500),
    @city            VARCHAR(100),
    @postcode        VARCHAR(20),
    @country         VARCHAR(100),
    @contactname1    VARCHAR(150),
    @contactphone1   VARCHAR(20),
    @contactname2    VARCHAR(150),
    @contactphone2   VARCHAR(20),
    @createdby       INT,
    @updatedby       INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @customerid = 0
    BEGIN
        INSERT INTO dbo.Customer
            (customername, customeraddress, city, country, postcode,
             contactname1, contactphone1, contactname2, contactphone2,
             createddate, createdby)
        VALUES
            (@customername, @customeraddress, @city, @country, @postcode,
             @contactname1, @contactphone1, @contactname2, @contactphone2,
             GETDATE(), @createdby);

        SELECT SCOPE_IDENTITY() AS customerid;
    END
    ELSE
    BEGIN
        UPDATE dbo.Customer
        SET customername    = @customername,
            customeraddress = @customeraddress,
            city            = @city,
            country         = @country,
            postcode        = @postcode,
            contactname1    = @contactname1,
            contactphone1   = @contactphone1,
            contactname2    = @contactname2,
            contactphone2   = @contactphone2,
            updateddate     = GETDATE(),
            updatedby       = @updatedby
        WHERE customerid = @customerid;

        SELECT @customerid AS customerid;
    END
END
GO

-- supplier_sp
IF OBJECT_ID('dbo.supplier_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.supplier_sp;
GO
CREATE PROCEDURE dbo.supplier_sp
    @supplierid      INT,
    @suppliername    VARCHAR(255),
    @supplieraddress VARCHAR(500),
    @city            VARCHAR(100),
    @postcode        VARCHAR(20),
    @country         VARCHAR(100),
    @contactname1    VARCHAR(150),
    @contactphone1   BIGINT,
    @contactname2    VARCHAR(150),
    @contactphone2   BIGINT,
    @createdby       INT,
    @updatedby       INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @supplierid = 0
    BEGIN
        INSERT INTO dbo.Supplier
            (suppliername, supplieraddress, city, country, postcode,
             contactname1, contactphone1, contactname2, contactphone2,
             createddate, createdby)
        VALUES
            (@suppliername, @supplieraddress, @city, @country, @postcode,
             @contactname1, @contactphone1, @contactname2, @contactphone2,
             GETDATE(), @createdby);

        SELECT SCOPE_IDENTITY() AS supplierid;
    END
    ELSE
    BEGIN
        UPDATE dbo.Supplier
        SET suppliername    = @suppliername,
            supplieraddress = @supplieraddress,
            city            = @city,
            country         = @country,
            postcode        = @postcode,
            contactname1    = @contactname1,
            contactphone1   = @contactphone1,
            contactname2    = @contactname2,
            contactphone2   = @contactphone2,
            updateddate     = GETDATE(),
            updatedby       = @updatedby
        WHERE supplierid = @supplierid;

        SELECT @supplierid AS supplierid;
    END
END
GO

-- item_sp
IF OBJECT_ID('dbo.item_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.item_sp;
GO
CREATE PROCEDURE dbo.item_sp
    @itemid       INT,
    @itemname     VARCHAR(255),
    @itemgroup    VARCHAR(100),
    @purchasrprice DECIMAL(18,2),
    @saleprice    DECIMAL(18,2),
    @barcode      VARCHAR(100),
    @itemcode     VARCHAR(50),
    @createdby    INT,
    @updatedby    INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @itemid = 0
    BEGIN
        INSERT INTO dbo.Item
            (itemcode, itemname, itemgroup, purchasrprice, saleprice, barcode,
             createddate, createdby)
        VALUES
            (@itemcode, @itemname, @itemgroup, @purchasrprice, @saleprice, @barcode,
             GETDATE(), @createdby);

        SELECT SCOPE_IDENTITY() AS itemid;
    END
    ELSE
    BEGIN
        UPDATE dbo.Item
        SET itemcode      = @itemcode,
            itemname      = @itemname,
            itemgroup     = @itemgroup,
            purchasrprice = @purchasrprice,
            saleprice     = @saleprice,
            barcode       = @barcode,
            updateddate   = GETDATE(),
            updatedby     = @updatedby
        WHERE itemid = @itemid;

        SELECT @itemid AS itemid;
    END
END
GO

-- purchaseinvoice_sp
IF OBJECT_ID('dbo.purchaseinvoice_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.purchaseinvoice_sp;
GO
CREATE PROCEDURE dbo.purchaseinvoice_sp
    @purchaseinvoiceid   INT,
    @supplierid          INT,
    @supplieraddress     VARCHAR(500),
    @purchaseinvoiceno   VARCHAR(50),
    @purchaseinvoicedate DATETIME,
    @supplierrference    VARCHAR(100),
    @notes               VARCHAR(500),
    @totalqty            DECIMAL(18,2),
    @totalamount         DECIMAL(18,2),
    @createdby           INT,
    @updatedby           INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @purchaseinvoiceid = 0
    BEGIN
        INSERT INTO dbo.Purchaseinvoice
            (supplierid, supplieraddress, purchaseinvoiceno, purchaseinvoicedate,
             supplierrference, notes, totalqty, totalamount, createddate, createdby)
        VALUES
            (@supplierid, @supplieraddress, @purchaseinvoiceno, @purchaseinvoicedate,
             @supplierrference, @notes, @totalqty, @totalamount, GETDATE(), @createdby);

        SELECT SCOPE_IDENTITY() AS purchaseinvoiceid;
    END
    ELSE
    BEGIN
        UPDATE dbo.Purchaseinvoice
        SET supplierid          = @supplierid,
            supplieraddress     = @supplieraddress,
            purchaseinvoiceno   = @purchaseinvoiceno,
            purchaseinvoicedate = @purchaseinvoicedate,
            supplierrference    = @supplierrference,
            notes               = @notes,
            totalqty            = @totalqty,
            totalamount         = @totalamount,
            updateddate         = GETDATE(),
            updatedby           = @updatedby
        WHERE purchaseinvoiceid = @purchaseinvoiceid;

        SELECT @purchaseinvoiceid AS purchaseinvoiceid;
    END
END
GO

-- purchaseinvoicedetail_sp
IF OBJECT_ID('dbo.purchaseinvoicedetail_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.purchaseinvoicedetail_sp;
GO
CREATE PROCEDURE dbo.purchaseinvoicedetail_sp
    @purchaseinvoiceid INT,
    @itemid            INT,
    @qty               DECIMAL(18,2),
    @rate              DECIMAL(18,2),
    @amount            DECIMAL(18,2),
    @createdby         INT,
    @updatedby         INT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.PurchaseInvoiceDetail
        (purchaseinvoiceid, itemid, qty, rate, amount, createdby)
    VALUES
        (@purchaseinvoiceid, @itemid, @qty, @rate, @amount, @createdby);

    SELECT SCOPE_IDENTITY() AS purchaseinvoicedetailid;
END
GO

-- salesinvoice_sp
IF OBJECT_ID('dbo.salesinvoice_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.salesinvoice_sp;
GO
CREATE PROCEDURE dbo.salesinvoice_sp
    @salesinvoiceid   INT,
    @customerid       INT,
    @customeraddress  VARCHAR(500),
    @salesinvoiceno   VARCHAR(50),
    @salesinvoicedate DATETIME,
    @customerreference VARCHAR(100),
    @notes            VARCHAR(500),
    @totalqty         DECIMAL(18,2),
    @totalamount      DECIMAL(18,2),
    @createdby        INT,
    @updatedby        INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @salesinvoiceid = 0
    BEGIN
        INSERT INTO dbo.SalesInvoice
            (customerid, customeraddress, salesinvoiceno, salesinvoicedate,
             customerreference, notes, totalqty, totalamount, createddate, createdby)
        VALUES
            (@customerid, @customeraddress, @salesinvoiceno, @salesinvoicedate,
             @customerreference, @notes, @totalqty, @totalamount, GETDATE(), @createdby);

        SELECT SCOPE_IDENTITY() AS salesinvoiceid;
    END
    ELSE
    BEGIN
        UPDATE dbo.SalesInvoice
        SET customerid        = @customerid,
            customeraddress   = @customeraddress,
            salesinvoiceno    = @salesinvoiceno,
            salesinvoicedate  = @salesinvoicedate,
            customerreference = @customerreference,
            notes             = @notes,
            totalqty          = @totalqty,
            totalamount       = @totalamount,
            updateddate       = GETDATE(),
            updatedby         = @updatedby
        WHERE salesinvoiceid = @salesinvoiceid;

        SELECT @salesinvoiceid AS salesinvoiceid;
    END
END
GO

-- salesinvoicedetail_sp
IF OBJECT_ID('dbo.salesinvoicedetail_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.salesinvoicedetail_sp;
GO
CREATE PROCEDURE dbo.salesinvoicedetail_sp
    @salesinvoiceid INT,
    @itemid         INT,
    @qty            DECIMAL(18,2),
    @rate           DECIMAL(18,2),
    @amount         DECIMAL(18,2),
    @createdby      INT,
    @updatedby      INT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO dbo.SalesInvoiceDetail
        (salesinvoiceid, itemid, qty, rate, amount, createdby)
    VALUES
        (@salesinvoiceid, @itemid, @qty, @rate, @amount, @createdby);

    SELECT SCOPE_IDENTITY() AS salesinvoicedetailid;
END
GO

-- payment_sp
IF OBJECT_ID('dbo.payment_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.payment_sp;
GO
CREATE PROCEDURE dbo.payment_sp
    @paymentid   INT,
    @paymentno   VARCHAR(50),
    @paymentdate DATETIME,
    @supplierid  INT,
    @totalamount DECIMAL(18,2),
    @createdby   INT,
    @updatedby   INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @paymentid = 0
    BEGIN
        INSERT INTO dbo.Payment
            (paymentno, paymentdate, supplierid, totalamount, createddate, createdby)
        VALUES
            (@paymentno, @paymentdate, @supplierid, @totalamount, GETDATE(), @createdby);

        SELECT SCOPE_IDENTITY() AS paymentid;
    END
    ELSE
    BEGIN
        UPDATE dbo.Payment
        SET paymentno   = @paymentno,
            paymentdate = @paymentdate,
            supplierid  = @supplierid,
            totalamount = @totalamount,
            updateddate = GETDATE(),
            updatedby   = @updatedby
        WHERE paymentid = @paymentid;

        SELECT @paymentid AS paymentid;
    END
END
GO

-- receipt_sp
IF OBJECT_ID('dbo.receipt_sp', 'P') IS NOT NULL DROP PROCEDURE dbo.receipt_sp;
GO
CREATE PROCEDURE dbo.receipt_sp
    @receiptid   INT,
    @receiptno   VARCHAR(50),
    @receiptdate DATETIME,
    @customerid  INT,
    @totalamount DECIMAL(18,2),
    @createdby   INT,
    @updatedby   INT
AS
BEGIN
    SET NOCOUNT ON;

    IF @receiptid = 0
    BEGIN
        INSERT INTO dbo.Receipt
            (receiptno, receiptdate, customerid, totalamount, createddate, createdby)
        VALUES
            (@receiptno, @receiptdate, @customerid, @totalamount, GETDATE(), @createdby);

        SELECT SCOPE_IDENTITY() AS receiptid;
    END
    ELSE
    BEGIN
        UPDATE dbo.Receipt
        SET receiptno   = @receiptno,
            receiptdate = @receiptdate,
            customerid  = @customerid,
            totalamount = @totalamount,
            updateddate = GETDATE(),
            updatedby   = @updatedby
        WHERE receiptid = @receiptid;

        SELECT @receiptid AS receiptid;
    END
END
GO

-- ============================================================
--  DEFAULT ADMIN USER  (username: admin | password: admin123, stored hashed)
--  Change password after first login!
-- ============================================================
INSERT INTO dbo.[User] (username, password, createddate, createdby)
VALUES ('admin', '240BE518FABD2724DDB6F04EEB1DA5967448D7E831C08C8FA822809F74C720A9', GETDATE(), 1);  -- SHA-256 of admin123
GO

-- ============================================================
--  VERIFY EVERYTHING WAS CREATED
-- ============================================================
SELECT 'TABLES' AS Type, TABLE_NAME AS Name
FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_TYPE = 'BASE TABLE'
UNION ALL
SELECT 'VIEW', TABLE_NAME
FROM INFORMATION_SCHEMA.VIEWS
UNION ALL
SELECT 'STORED PROC', ROUTINE_NAME
FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_TYPE = 'PROCEDURE'
ORDER BY Type, Name;
GO

PRINT '============================================';
PRINT ' UVTECH BIZ Database Created Successfully!';
PRINT ' Login: admin / admin123';
PRINT '============================================';
