#!/bin/bash
set -e

# MSSQL 서버가 준비될 때까지 대기
wait_for_sqlserver() {
  echo "Waiting for SQL Server to start..."
  for i in {1..60}; do
    if /opt/mssql-tools/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -Q "SELECT 1" 2>/dev/null || \
       /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -Q "SELECT 1" 2>/dev/null; then
      echo "SQL Server is ready."
      return 0
    fi
    sleep 1
  done
  echo "SQL Server did not start in time."
  return 1
}

# SQL Server를 백그라운드에서 시작
/opt/mssql/bin/sqlservr &
SQL_PID=$!

# SQL Server가 준비될 때까지 대기
wait_for_sqlserver

# 초기화 스크립트 실행
SQLCMD=/opt/mssql-tools/bin/sqlcmd
[ -x /opt/mssql-tools18/bin/sqlcmd ] && SQLCMD=/opt/mssql-tools18/bin/sqlcmd

echo "Running initialization script..."
$SQLCMD -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -d master -i /usr/local/bin/init.sql

echo "MSSQL initialization completed."

# SQL Server 프로세스가 종료될 때까지 대기
wait $SQL_PID
