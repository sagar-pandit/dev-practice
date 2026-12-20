# SQL Server Setup: Docker Container + VS Code (mssql)

SQL-only guide. The general toolchain (.NET, Node, Git, Docker Desktop, VS Code extensions) is in `SETUP.md`.

Started: 2026-12-20
Status: Container running with auto-restart. Connected from VS Code. CRUD script committed to the repo at `db/crud.sql`. Backup not yet tested.

Never store the SA password in this file, in the repo, or in a commit message.

---

## 1. Components

| Item | Value |
|------|-------|
| Image | `mcr.microsoft.com/mssql/server:2025-latest` (SQL Server 2025) |
| Container name | `sql2025` |
| Data volume | `sqldata` (named volume, persists across restarts and removal) |
| Restart policy | `unless-stopped` (comes back once Docker Desktop is running) |
| Port | `1433`, limited to this laptop with `127.0.0.1` (see issue S for the first container) |
| Login | `sa` (SQL Login) |
| Password | Windows Credential Manager, target `sql-local-sa`, user `sa` |
| VS Code profile | `Local SQL 2025` |
| Sample database | `SampleDb`, table `dbo.Customers` |
| Script | `C:\dev\repo\dev-practice\db\crud.sql` (committed as `436fff7`) |
| Extension | SQL Server (mssql), `ms-mssql.mssql` |

Install the extension if it is missing:

```powershell
code --install-extension ms-mssql.mssql
```

## 2. Choose the SA password

- SQL Server requires at least 8 characters with uppercase, lowercase, a digit, and a symbol.
- You choose it. It is not an existing password.
- Save it in Credential Manager before starting the container:
  1. Press the Windows key, type **Credential Manager**, and open it.
  2. Click **Windows Credentials**, then **Add a generic credential**.
  3. Internet or network address: `sql-local-sa`. User name: `sa`. Password: your SA password. Click **OK**.
- If you lose it, you do not need to delete your data. Docker keeps the password the container was created with. This prints the container's settings, including that password in plain text, so run it only when nobody can see your screen:

  ```powershell
  docker inspect -f "{{range .Config.Env}}{{println .}}{{end}}" sql2025
  ```

- For the same reason, anyone who can use Docker on this laptop can read the password. Don't reuse it anywhere else.

## 3. Create the volume and start the container

Run in PowerShell 7. Read the password as a secure prompt so it stays out of history and out of the command line.

```powershell
# Named volume for the database files
docker volume create sqldata

# Read the SA password into this session only
$secure = Read-Host "SA password" -AsSecureString
$env:MSSQL_SA_PASSWORD = [System.Net.NetworkCredential]::new("", $secure).Password

# Start SQL Server
docker run -d --name sql2025 `
  -e "ACCEPT_EULA=Y" `
  -e "MSSQL_SA_PASSWORD" `
  -p 127.0.0.1:1433:1433 `
  -v sqldata:/var/opt/mssql `
  mcr.microsoft.com/mssql/server:2025-latest

# Restart automatically whenever Docker starts
docker update --restart unless-stopped sql2025

# Clear the password from this session
Remove-Item Env:MSSQL_SA_PASSWORD
```

What each part does:
- `docker volume create sqldata`: database files live in a Docker-managed volume, not inside the container.
- `Read-Host -AsSecureString`: hides the password while you type and keeps it out of your command history.
- `ACCEPT_EULA=Y`: accepts the SQL Server license. The Developer edition in this container is free for development and testing only.
- `-e "MSSQL_SA_PASSWORD"` with no value: Docker reads the value from your session, so it is not on the command line.
- `-p 127.0.0.1:1433:1433`: exposes SQL Server on port 1433 of this laptop only. Without `127.0.0.1`, other devices on your network may be able to reach it, depending on your firewall.
- `-v sqldata:/var/opt/mssql`: mounts the volume where SQL Server stores data.
- `docker update --restart unless-stopped`: the container starts whenever Docker starts, unless you stopped it yourself. After a reboot, that happens only once Docker Desktop is running. To make it automatic, turn on "Start Docker Desktop when you sign in to your computer" in Docker Desktop under Settings > General.

**Checkpoint:**
```powershell
docker ps
docker logs sql2025 --tail 20
docker inspect -f "{{.HostConfig.RestartPolicy.Name}}" sql2025
```
- `docker ps` shows `sql2025`, status `Up`, and `127.0.0.1:1433->1433/tcp`. If it shows `0.0.0.0:1433`, see issue S.
- The logs include "SQL Server is now ready for client connections." A self-signed certificate warning in the logs is expected.
- The inspect command prints `unless-stopped`.

## 4. Connect from VS Code

1. Open the SQL Server icon in the Activity Bar, then **Add Connection**.
2. Fill in the connection form:

| Field | Value |
|-------|-------|
| Profile Name | `Local SQL 2025` |
| Input type | Parameters |
| Server name | `127.0.0.1` (not `localhost`, which can fail when the port is limited to this laptop) |
| Port | `1433` |
| Trust server certificate | Checked (self-signed certificate, local only) |
| Authentication type | SQL Login |
| User name | `sa` |
| Password | Your SA password |
| Save Password | Unchecked (VS Code asks each time) |

3. Click **Test connection**, then **Connect**.

**Checkpoint:** `Local SQL 2025` shows connected in the SQL Server panel. Expanding it shows `master`, `model`, `msdb`, and `tempdb`.

**Reconnecting:** after a VS Code restart, or after moving a `.sql` file, the status bar may show **Connect to MSSQL**. Click it, choose `Local SQL 2025`, and enter the password. The status bar should then show `127.0.0.1` and the database name.

**Trust server certificate:** check it only for this local container. Never check it for a remote server.

## 5. CRUD script

File: `C:\dev\repo\dev-practice\db\crud.sql`. Connect the file to `Local SQL 2025` in the status bar. Run the whole file with **Ctrl+Shift+E**, or select a block and run only that.

```sql
-- Step 1: create the sample database (run once)
IF DB_ID(N'SampleDb') IS NULL
    CREATE DATABASE SampleDb;
GO

USE SampleDb;
GO

-- Step 2: create a table (run once)
IF OBJECT_ID(N'dbo.Customers', N'U') IS NULL
    CREATE TABLE dbo.Customers (
        Id        INT IDENTITY(1,1) PRIMARY KEY,
        FirstName NVARCHAR(50)  NOT NULL,
        LastName  NVARCHAR(50)  NOT NULL,
        Email     NVARCHAR(150) NULL,
        CreatedAt DATETIME2     NOT NULL DEFAULT SYSUTCDATETIME()
    );
GO

-- CREATE
INSERT INTO dbo.Customers (FirstName, LastName, Email)
VALUES (N'Ada',  N'Lovelace', N'ada@example.com'),
       (N'Alan', N'Turing',   N'alan@example.com');
GO

-- READ
SELECT Id, FirstName, LastName, Email, CreatedAt
FROM dbo.Customers;
GO

-- UPDATE
UPDATE dbo.Customers
SET Email = N'ada.lovelace@example.com'
WHERE Id = 1;
GO

-- DELETE
DELETE FROM dbo.Customers
WHERE Id = 2;
GO

-- Confirm the result
SELECT Id, FirstName, LastName, Email FROM dbo.Customers;
GO
```

**Verified result:** the final `SELECT` returned one row: Id 1, Ada Lovelace, `ada.lovelace@example.com`.

Notes:
- `GO` is a batch separator, like in SSMS.
- `USE SampleDb` switches the database, like the database dropdown in SSMS.
- The `INSERT` is not idempotent. Running the file again adds duplicate rows. To start over, run `TRUNCATE TABLE dbo.Customers;` in `SampleDb` first. It removes all rows and resets the Ids to 1. `DELETE` does not reset the Ids, so the UPDATE and DELETE steps, which use Ids 1 and 2, would match nothing.

## 6. Daily commands and reset

```powershell
docker start sql2025           # start if stopped
docker stop sql2025            # stop
docker ps -a                   # list containers, including stopped
docker logs sql2025 --tail 20  # check readiness
```

**Destructive reset.** This deletes ALL SQL data in the `sqldata` volume. Run it only if you accept losing the data:

```powershell
docker rm -f sql2025
docker volume rm sqldata
```

Then repeat section 3, including the `docker update` line.

## 7. Backup (not yet tested)

These commands are written but have not been run yet. Test them on `SampleDb` before you rely on them.

Step 1: create a local backup folder on Windows:

```powershell
New-Item -ItemType Directory -Force -Path C:\dev\backups
```

Step 2: run this T-SQL in the editor, connected to `Local SQL 2025`. It writes the backup to the data volume inside the container:

```sql
BACKUP DATABASE SampleDb
TO DISK = N'/var/opt/mssql/data/SampleDb.bak'
WITH INIT, COMPRESSION;
GO
```

Step 3: copy the file out to Windows:

```powershell
docker cp sql2025:/var/opt/mssql/data/SampleDb.bak C:\dev\backups\SampleDb.bak
```

**Checkpoint:** `C:\dev\backups\SampleDb.bak` exists.

### Restore (not yet tested)

**This replaces everything currently in `SampleDb` with the backup.**

Step 1: only if you are restoring from `C:\dev\backups`, copy the file into the container and let SQL Server read it:

```powershell
docker cp C:\dev\backups\SampleDb.bak sql2025:/var/opt/mssql/data/SampleDb.bak
docker exec -u 0 sql2025 chown mssql /var/opt/mssql/data/SampleDb.bak
```

Step 2: run this in the editor, connected to `Local SQL 2025`. It switches to `master` and closes other connections first, because a restore fails while anything is using the database:

```sql
USE master;
GO

IF DB_ID(N'SampleDb') IS NOT NULL
    ALTER DATABASE SampleDb SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
GO

RESTORE DATABASE SampleDb
FROM DISK = N'/var/opt/mssql/data/SampleDb.bak'
WITH REPLACE;
GO

ALTER DATABASE SampleDb SET MULTI_USER;
GO
```

**Checkpoint:** `SELECT * FROM SampleDb.dbo.Customers;` returns the rows from the backup.

## 8. SQL issues and fixes

| ID | Symptom | Cause | Fix |
|----|---------|-------|-----|
| D | Did not know the SA password | It's a password you create | Choose one that meets the rules. Save it in Credential Manager before starting. |
| E | Lost the password after container start | It was not saved | Read it from the container's settings (section 2). No data is lost. |
| F | `docker run` said image not found | Image not downloaded yet | Docker pulled it automatically. The first pull is slow. |
| H | Connection fails on self-signed certificate | Local container uses a self-signed certificate | Check "Trust server certificate" for this local connection only. |
| I | Running `crud.sql` again adds duplicate rows | `INSERT` is not idempotent | Run `TRUNCATE TABLE dbo.Customers;` first (section 5). |
| P | Container not running after a reboot | Docker Desktop is not running, or the container has no restart policy | Start Docker Desktop. The restart policy is already set (section 3). |
| Q | Status bar shows "Connect to MSSQL" after restart or moving the file | Connections are tied to the editor session and file path | Reconnect from the status bar (section 4). |
| S | `docker ps` shows `0.0.0.0:1433->1433/tcp` | The first container was created with `-p 1433:1433`, which listens on every network interface | Run `docker rm -f sql2025`, then repeat section 3 with the same SA password. The data stays in the `sqldata` volume. Do not remove the volume. |

## 9. Open items

- [x] Container runs with restart policy `unless-stopped`.
- [x] CRUD script committed to the repo at `db/crud.sql`.
- [ ] Recreate the container so port 1433 is limited to this laptop (issue S).
- [ ] Test the backup and the restore in section 7 and record the result here.
- [ ] Add the Customers table and CRUD endpoint to the .NET API (next step).
- [ ] Azure SQL vs. container decision before any deploy.
