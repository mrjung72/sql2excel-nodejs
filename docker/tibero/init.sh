#!/bin/bash
set -e

# Tibero 초기화 및 시작 스크립트 (템플릿)
# 실제 Tibero 버전에 따라 명령어와 경로가 다를 수 있습니다.

export TB_HOME=${TB_HOME:-/tibero}
export TB_SID=${TB_SID:-tibero}
export TB_DB=${TB_DB:-tibero}
export PATH=$TB_HOME/bin:$TB_HOME/client/bin:$PATH

# 데이터베이스 디렉토리 생성
mkdir -p /tibero/database

# Tibero 설정 파일 예시 (필요시 복사/생성)
# cat > $TB_HOME/config/$TB_SID.tip <<EOF
# ...
# EOF

# 첫 시작 시 데이터베이스가 없으면 생성 (버전별로 명령어가 다름)
if [ ! -f "/tibero/database/tibero.system" ]; then
    echo "Creating Tibero database..."
    # Tibero 버전에 맞게 데이터베이스 생성 명령어를 추가하세요.
    # 예시:
    # tbcmd create database $TB_DB user=$TB_USER password=$TB_PASSWORD
fi

# Tibero 리스너 및 DB 시작
echo "Starting Tibero..."
# tbboot listener
# tbboot database $TB_DB

# 컨테이너가 종료되지 않도록 대기
tail -f /dev/null
