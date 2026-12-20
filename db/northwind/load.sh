#!/bin/bash
# Runs inside the SQL Server container. Uses the container's own SA password.
set -e
export SQLCMDPASSWORD="$MSSQL_SA_PASSWORD"
sql() { /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -b -I "$@"; }

exists=$(sql -h -1 -W -Q "SET NOCOUNT ON; SELECT COUNT(*) FROM sys.databases WHERE name = N'Northwind'")
if [ "$exists" != "0" ]; then
    echo "Northwind already exists. Nothing changed."
    exit 0
fi

sql -Q "CREATE DATABASE Northwind"
if ! sql -d Northwind -i /tmp/instnwnd.sql; then
    sql -Q "DROP DATABASE Northwind"
    echo "Load failed. The half-built Northwind database was removed." >&2
    exit 1
fi

sql -d Northwind -W -Q "SET NOCOUNT ON;
SELECT 'Categories' AS TableName, COUNT(*) AS [Rows] FROM Categories
UNION ALL SELECT 'Products', COUNT(*) FROM Products
UNION ALL SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Order Details', COUNT(*) FROM [Order Details]"
