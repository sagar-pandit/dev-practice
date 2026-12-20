# Loads the Northwind sample database into a running SQL Server container.
# Usage: .\db\northwind\load.ps1            (container sql2025)
param([string]$Container = "sql2025")

$ErrorActionPreference = "Stop"
$PSNativeCommandUseErrorActionPreference = $true

docker cp "$PSScriptRoot/instnwnd.sql" "${Container}:/tmp/instnwnd.sql"
docker cp "$PSScriptRoot/load.sh" "${Container}:/tmp/load-northwind.sh"
docker exec $Container bash /tmp/load-northwind.sh
