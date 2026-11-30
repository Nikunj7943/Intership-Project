-- Existing database ke liye: data delete kiye bina plain-text passwords ko SHA-256 hash me convert karta hai.
-- Ek hi baar chalana (dobara chalane par safe hai: sirf plain-text rows hash hoti hain).
USE UVTECH_BIZ;
GO
ALTER TABLE dbo.[User] ALTER COLUMN password VARCHAR(64) NOT NULL;
GO
UPDATE dbo.[User]
SET password = CONVERT(VARCHAR(64), HASHBYTES('SHA2_256', password), 2)
WHERE LEN(password) <> 64;
GO
CREATE OR ALTER PROCEDURE dbo.user_sp
    @userid    INT,
    @username  VARCHAR(100),
    @password  VARCHAR(64) = NULL,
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
        SET username = @username, password = ISNULL(@password, password),
            updateddate = GETDATE(), updatedby = @updatedby
        WHERE userid = @userid;
        SELECT @userid AS userid;
    END
END
GO
