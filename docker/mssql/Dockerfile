# MSSQL 테스트용 초기화 이미지
# SQL Server 공식 이미지 기반으로, sample 로그인과 ERP_DB/sourceDB 데이터베이스를 미리 생성합니다.

FROM mcr.microsoft.com/mssql/server:2022-latest

USER root

# 초기화 스크립트 복사
COPY init.sh /usr/local/bin/init.sh
COPY init.sql /usr/local/bin/init.sql

# 실행 권한 부여
RUN chmod +x /usr/local/bin/init.sh

# mssqltools 경로 유지
ENV PATH="/opt/mssql-tools/bin:/opt/mssql-tools18/bin:${PATH}"

USER mssql

ENTRYPOINT ["/usr/local/bin/init.sh"]
