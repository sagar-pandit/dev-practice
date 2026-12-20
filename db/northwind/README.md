# Northwind sample database

`instnwnd.sql` is Microsoft's script, unchanged apart from line endings. Source:
<https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs>

Start the `sql2025` container (see [SQL-SETUP.md](../../SQL-SETUP.md)), then run from the repo root:

```powershell
.\db\northwind\load.ps1
```

If `Northwind` already exists, the loader changes nothing.
