# Sample databases for practicing SQL and .NET

This guide helps you choose a free practice database, load it into this project's SQL Server container, and read it from a .NET app.

**Before you start:** finish [SETUP.md](../SETUP.md) and sections 1 to 4 of [SQL-SETUP.md](../SQL-SETUP.md). Docker Desktop must be open and the `sql2025` container must be running.

Last tested on: 2026-12-20, with SQL Server 2025 in Docker and .NET 10

> [!WARNING]
> Use these databases only for practice on your own computer. Never put your SA password in a file in this repo.

## Contents

- [Which database should I use?](#which-database-should-i-use)
- [Step 1: Create a downloads folder](#step-1-create-a-downloads-folder)
- [Step 2: Load Northwind](#step-2-load-northwind)
- [Step 3: Load AdventureWorks](#step-3-load-adventureworks)
- [Step 4: Use Northwind in a .NET app](#step-4-use-northwind-in-a-net-app)
- [Load the other SQL Server samples](#load-the-other-sql-server-samples)
- [Practice online without installing anything](#practice-online-without-installing-anything)
- [Remove a sample database](#remove-a-sample-database)
- [Troubleshooting](#troubleshooting)

---

## Which database should I use?

**Start with Northwind. Move on to AdventureWorks** when joins feel comfortable.

### For SQL Server

| Database | What it models | Good for practicing | Download | Space once loaded |
|----------|----------------|---------------------|----------|-------------------|
| **Northwind** | A small trading company: customers, orders, products | CRUD (create, read, update, delete), joins, a first EF Core project | [Microsoft samples](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs), 1 MB | 80 MB |
| **pubs** | A book publisher | Very basic queries | Same page as Northwind, under 1 MB | 16 MB |
| **Chinook** | A digital music store | EF Core. Also has versions for SQLite, MySQL and PostgreSQL | [lerocha/chinook-database](https://github.com/lerocha/chinook-database), 1 MB | 80 MB |
| **AdventureWorksLT** | A smaller AdventureWorks | Web API and MVC demos. Also offered as sample data when you create an Azure SQL Database | [Microsoft releases](https://github.com/microsoft/sql-server-samples/releases/tag/adventureworks), 2 MB | 23 MB |
| **AdventureWorks** | A bicycle manufacturer with many schemas | Complex joins, stored procedures, performance | Same page, 48 MB | 336 MB |
| **AdventureWorksDW** | The data warehouse version | Star schemas and reporting | Same page, 24 MB | 208 MB |
| **WideWorldImporters** | A wholesale distributor. A data warehouse version (DW) is also available | Newer features: temporal tables, JSON, columnstore | [Microsoft releases](https://github.com/microsoft/sql-server-samples/releases/tag/wide-world-importers-v1.0), 121 MB | 3.2 GB |
| **Contoso** | Large retail sales data | Analytics and Power BI | [Contoso Data Generator](https://github.com/sql-bi/Contoso-Data-Generator), or its [ready-made backups](https://github.com/sql-bi/Contoso-Data-Generator-V2-Data/releases) from 6 MB to several GB | Depends on the version. Not tested here |
| **Stack Overflow** | Real data from the Q&A site | Indexing and query tuning | [Brent Ozar's download page](https://www.brentozar.com/archive/2015/10/how-to-download-the-stack-overflow-database-via-bittorrent/) | Many GB. Not tested here |

### For MySQL or PostgreSQL

These don't load into this project's SQL Server container.

| Database | What it models | Where to get it |
|----------|----------------|-----------------|
| **Sakila** | A DVD rental store, for MySQL | [MySQL documentation](https://dev.mysql.com/doc/sakila/en/) |
| **Pagila** | The same store, for PostgreSQL | [devrimgunduz/pagila](https://github.com/devrimgunduz/pagila) |

---

## Step 1: Create a downloads folder

Keep the downloads outside the repo, so they never end up in Git. In PowerShell 7, run:

```powershell
New-Item -ItemType Directory -Force -Path C:\dev\samples
```

Check that the container is running:

```powershell
docker ps
```

The list should include `sql2025` with the status `Up`. If it doesn't, run `docker start sql2025`.

---

## Step 2: Load Northwind

Northwind comes as a `.sql` script that creates tables and fills them.

> [!WARNING]
> Microsoft's script doesn't create a database. If you run it unchanged, it puts its tables in whichever database you're connected to, often `master`, a system database. Don't skip part 2 below.

1. Download the script:

   ```powershell
   Invoke-WebRequest "https://raw.githubusercontent.com/microsoft/sql-server-samples/master/samples/databases/northwind-pubs/instnwnd.sql" -OutFile C:\dev\samples\instnwnd.sql
   ```

2. Add four lines to the top, which create the `Northwind` database and switch to it. Run this block **once**:

   ```powershell
   $sql = Get-Content C:\dev\samples\instnwnd.sql -Raw
   Set-Content C:\dev\samples\instnwnd.sql ("CREATE DATABASE Northwind;`nGO`nUSE Northwind;`nGO`n" + $sql)
   ```

3. Check the first four lines:

   ```powershell
   Get-Content C:\dev\samples\instnwnd.sql -TotalCount 4
   ```

   You should see `CREATE DATABASE Northwind;`, `GO`, `USE Northwind;` and `GO`.

4. Open the script in VS Code:

   ```powershell
   code C:\dev\samples\instnwnd.sql
   ```

5. Click **Connect to MSSQL** in the bottom bar, choose `Local SQL 2025` and enter your SA password.
6. Press **Ctrl + Shift + E** to run the whole file.
7. Check the result. Open a new query, connect it the same way, and run:

   ```sql
   SELECT COUNT(*) AS Customers FROM Northwind.dbo.Customers;
   SELECT COUNT(*) AS Orders FROM Northwind.dbo.Orders;
   ```

   You should see **91** customers and **830** orders.

### Try a first join

```sql
USE Northwind;
GO

SELECT TOP 5 c.CompanyName, COUNT(*) AS OrderCount
FROM dbo.Customers AS c
JOIN dbo.Orders AS o ON o.CustomerID = c.CustomerID
GROUP BY c.CompanyName
ORDER BY OrderCount DESC;
```

This lists the five customers with the most orders.

---

## Step 3: Load AdventureWorks

AdventureWorks comes as a `.bak` file, which is a SQL Server backup. You copy it into the container and restore it.

1. Download the backup made for SQL Server 2025 (48 MB):

   ```powershell
   Invoke-WebRequest "https://github.com/microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorks2025.bak" -OutFile C:\dev\samples\AdventureWorks2025.bak
   ```

2. Copy it into the container:

   ```powershell
   docker cp C:\dev\samples\AdventureWorks2025.bak sql2025:/var/opt/mssql/data/AdventureWorks2025.bak
   ```

3. Let SQL Server read the file:

   ```powershell
   docker exec -u 0 sql2025 chown mssql /var/opt/mssql/data/AdventureWorks2025.bak
   ```

4. In VS Code, open a new query connected to `Local SQL 2025` and run:

   ```sql
   RESTORE DATABASE AdventureWorks2025
   FROM DISK = N'/var/opt/mssql/data/AdventureWorks2025.bak'
   WITH MOVE N'AdventureWorks'     TO N'/var/opt/mssql/data/AdventureWorks2025.mdf',
        MOVE N'AdventureWorks_log' TO N'/var/opt/mssql/data/AdventureWorks2025_log.ldf';
   ```

   The `MOVE` lines are needed because the backup remembers Windows folders that don't exist inside the Linux container.

5. Check the result:

   ```sql
   SELECT COUNT(*) AS Products FROM AdventureWorks2025.Production.Product;
   ```

   You should see **504**.

6. Delete the copy of the backup inside the container to save space. The restored database isn't affected:

   ```powershell
   docker exec -u 0 sql2025 rm /var/opt/mssql/data/AdventureWorks2025.bak
   ```

---

## Step 4: Use Northwind in a .NET app

You'll create a small web API and let EF Core write the C# classes for you. Generating classes from an existing database is called **scaffolding**.

1. Create the project outside this repo:

   ```powershell
   cd C:\dev\samples
   dotnet new webapi -n NorthwindDemo --framework net10.0
   cd NorthwindDemo
   ```

2. Add the two EF Core packages:

   ```powershell
   dotnet add package Microsoft.EntityFrameworkCore.SqlServer --version "10.0.*"
   dotnet add package Microsoft.EntityFrameworkCore.Design --version "10.0.*"
   ```

3. Turn on User Secrets, which keeps the password in your Windows user folder instead of the project:

   ```powershell
   dotnet user-secrets init
   ```

4. Type your SA password when asked. Run this line on its own:

   ```powershell
   $secure = Read-Host "SA password" -AsSecureString
   ```

5. Save the connection string, then clear the password from the window:

   ```powershell
   $pw = [System.Net.NetworkCredential]::new("", $secure).Password.Replace("'", "''")
   dotnet user-secrets set "ConnectionStrings:Northwind" "Server=127.0.0.1,1433;Database=Northwind;User ID=sa;Password='$pw';TrustServerCertificate=True"
   Remove-Variable pw, secure
   ```

   `TrustServerCertificate=True` accepts the container's self-signed certificate. Use it only for this local container.

6. Generate the classes:

   ```powershell
   dotnet ef dbcontext scaffold "Name=ConnectionStrings:Northwind" Microsoft.EntityFrameworkCore.SqlServer -o Models
   ```

   A `Models` folder appears, with files such as `Customer.cs`, `Order.cs` and `NorthwindContext.cs`. The password isn't written into any of them.

7. Open the project with `code .` and replace everything in `Program.cs` with:

   ```csharp
   using Microsoft.EntityFrameworkCore;
   using NorthwindDemo.Models;

   var builder = WebApplication.CreateBuilder(args);

   builder.Services.AddDbContext<NorthwindContext>(options =>
       options.UseSqlServer("Name=ConnectionStrings:Northwind"));

   var app = builder.Build();

   app.MapGet("/customers", async (NorthwindContext db) =>
       await db.Customers
           .OrderBy(c => c.CompanyName)
           .Take(5)
           .Select(c => new { c.CustomerId, c.CompanyName, c.City })
           .ToListAsync());

   app.Run();
   ```

8. Start the app:

   ```powershell
   dotnet run -- --urls http://localhost:5080
   ```

9. Open [http://localhost:5080/customers](http://localhost:5080/customers) in your browser. You should see five customers, starting with **Alfreds Futterkiste**.
10. Press **Ctrl + C** in the terminal to stop the app.

> [!NOTE]
> Many tutorials use `Server=(localdb)\MSSQLLocalDB;...;Trusted_Connection=True`. That's for LocalDB, a small SQL Server that installs on Windows. This project uses a Docker container instead, so use the connection string above.

---

## Load the other SQL Server samples

### pubs and Chinook

These scripts create their own database, so you don't need to add any lines.

> [!WARNING]
> Both scripts delete an existing database with the same name first. Running one again erases your changes.

Download pubs:

```powershell
Invoke-WebRequest "https://raw.githubusercontent.com/microsoft/sql-server-samples/master/samples/databases/northwind-pubs/instpubs.sql" -OutFile C:\dev\samples\instpubs.sql
```

Download Chinook:

```powershell
Invoke-WebRequest "https://github.com/lerocha/chinook-database/releases/latest/download/Chinook_SqlServer.sql" -OutFile C:\dev\samples\Chinook_SqlServer.sql
```

Open the file in VS Code, connect to `Local SQL 2025`, and press **Ctrl + Shift + E**. To check, count the rows:

```sql
SELECT COUNT(*) AS Authors FROM pubs.dbo.authors;      -- 23
SELECT COUNT(*) AS Tracks  FROM Chinook.dbo.Track;     -- 3503
```

### AdventureWorksLT, AdventureWorksDW and WideWorldImporters

Follow [Step 3](#step-3-load-adventureworks), but change the file name in every command and use the matching `RESTORE` below.

| Database | Download link |
|----------|---------------|
| AdventureWorksLT | [AdventureWorksLT2025.bak](https://github.com/microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorksLT2025.bak) |
| AdventureWorksDW | [AdventureWorksDW2025.bak](https://github.com/microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorksDW2025.bak) |
| WideWorldImporters | [WideWorldImporters-Full.bak](https://github.com/microsoft/sql-server-samples/releases/download/wide-world-importers-v1.0/WideWorldImporters-Full.bak) |

**AdventureWorksLT** (the names inside this backup really do say 2022):

```sql
RESTORE DATABASE AdventureWorksLT2025
FROM DISK = N'/var/opt/mssql/data/AdventureWorksLT2025.bak'
WITH MOVE N'AdventureWorksLT2022_Data' TO N'/var/opt/mssql/data/AdventureWorksLT2025.mdf',
     MOVE N'AdventureWorksLT2022_Log'  TO N'/var/opt/mssql/data/AdventureWorksLT2025_log.ldf';
```

**AdventureWorksDW:**

```sql
RESTORE DATABASE AdventureWorksDW2025
FROM DISK = N'/var/opt/mssql/data/AdventureWorksDW2025.bak'
WITH MOVE N'AdventureWorksDW'     TO N'/var/opt/mssql/data/AdventureWorksDW2025.mdf',
     MOVE N'AdventureWorksDW_log' TO N'/var/opt/mssql/data/AdventureWorksDW2025_log.ldf';
```

**WideWorldImporters** (needs about 3.2 GB of free space):

```sql
RESTORE DATABASE WideWorldImporters
FROM DISK = N'/var/opt/mssql/data/WideWorldImporters-Full.bak'
WITH MOVE N'WWI_Primary'         TO N'/var/opt/mssql/data/WideWorldImporters.mdf',
     MOVE N'WWI_UserData'        TO N'/var/opt/mssql/data/WideWorldImporters_UserData.ndf',
     MOVE N'WWI_Log'             TO N'/var/opt/mssql/data/WideWorldImporters.ldf',
     MOVE N'WWI_InMemory_Data_1' TO N'/var/opt/mssql/data/WideWorldImporters_InMemory_Data_1';
```

For any other `.bak` file, this shows the names to use after `MOVE`. **Replace `YourFile.bak` with the file's name:**

```sql
RESTORE FILELISTONLY FROM DISK = N'/var/opt/mssql/data/YourFile.bak';
```

---

## Practice online without installing anything

- [db<>fiddle](https://dbfiddle.uk) runs SQL Server queries in your browser.
- [Stack Exchange Data Explorer](https://data.stackexchange.com) lets you query real Stack Overflow data with T-SQL, SQL Server's version of SQL.

Neither gives you a connection string, so a .NET app can't use them. For that, use the container in this guide.

---

## Remove a sample database

> [!WARNING]
> This permanently deletes the database and every change you made in it. Check the name before you run it.

```sql
USE master;
GO

ALTER DATABASE Northwind SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
DROP DATABASE Northwind;
GO
```

**Replace `Northwind` in both lines** to remove a different sample.

---

## Troubleshooting

| What you see | Why | Fix |
|--------------|-----|-----|
| `A network-related or instance-specific error occurred` | The container isn't running, or the app used `localhost`. On some computers `localhost` tries a newer type of address (IPv6) first, and the container listens only on `127.0.0.1` | Run `docker start sql2025`, and use `127.0.0.1` as the server name |
| `Login failed for user 'sa'` | The password is wrong | Repeat parts 4 and 5 of [Step 4](#step-4-use-northwind-in-a-net-app) |
| `The certificate chain was issued by an authority that is not trusted` | The container uses a self-signed certificate | Add `TrustServerCertificate=True` to the connection string, for this local container only |
| `Database 'Northwind' already exists` | You've already loaded it | Use it as it is, or [remove it](#remove-a-sample-database) and load it again |
| Northwind tables are in `master` | The script ran without the four extra lines | Follow [Step 2](#step-2-load-northwind) from part 1. The extra tables in `master` are harmless, but delete only tables you're sure came from Northwind |
| `Directory lookup for the file ... failed` during a restore | The `MOVE` lines are missing | Use the full `RESTORE` command from this guide |
| `Operating system error 5(Access is denied.)` during a restore | SQL Server can't read the backup file | Run the `chown` command in part 3 of [Step 3](#step-3-load-adventureworks) |
| `dotnet ef` is not recognized | The EF Core tool isn't installed | Follow [Step 11 in SETUP.md](../SETUP.md#step-11-ef-core-cli) |
