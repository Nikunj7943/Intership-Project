# UVTECH BIZ

Windows Forms (C#, .NET Framework 4.7.2) billing/inventory desktop app with SQL Server backend.
Modules: Customer, Supplier, Item, Purchase Invoice, Sales Invoice, Payment, Receipt, User.

## Setup
1. Install SQL Server Express (instance name `SQLEXPRESS`).
2. Run `Database/UVTECH_BIZ_setup.sql` in SSMS (fresh DB: creates tables, views, stored procedures, admin user).
   - Existing DB with old plain-text passwords? Run `Database/migrate_password_hashing.sql` instead.
3. Open `UVTECH BIZ/UVTECH BIZ/UVTECH BIZ.sln` in Visual Studio. Connection string is in `App.config` (default `.\SQLEXPRESS`).
4. Build and run. Login: `admin` / `admin123` (change it from the User screen).

## Security notes
- Passwords are stored as SHA-256 hashes (never plain text). Leaving the password blank while editing a user keeps the old one.
- All id-based queries and deletes use SQL parameters.
