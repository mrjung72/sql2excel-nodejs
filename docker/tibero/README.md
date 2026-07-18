# Tibero Docker 이미지

이 디렉토리는 SQL2Excel의 Tibero 지원을 테스트하기 위한 Docker 이미지를 빌드하기 위한 템플릿입니다.

## 주의

Tibero는 공식 Docker 이미지를 제공하지 않습니다. 따라서 직접 설치 파일과 라이선스를 준비해야 합니다.

## 준비물

1. **Tibero 설치 파일**: `tibero6-bin-*.tar.gz` 또는 `tibero7-bin-*.tar.gz`
2. **라이선스 파일**: `license.xml` 또는 `LICENSE`

## 빌드 방법

이 디렉토리에 설치 파일과 라이선스를 복사한 후:

```bash
docker build -t sql2excel-tibero ./docker/tibero
```

## 실행 방법

```bash
docker compose --profile tibero up -d
```

## SQL2Excel 연결 설정 예시

```json
{
  "tiberoDB": {
    "type": "tibero",
    "user": "tibero",
    "password": "tibero",
    "server": "localhost",
    "port": 8629,
    "serviceName": "tibero"
  }
}
```

## 참고

- `init.sh`는 템플릿입니다. 실제 Tibero 버전에 맞게 데이터베이스 생성 및 시작 명령어를 수정해야 합니다.
- Tibero는 Oracle과 높은 호환성을 가지며, `oracledb` 드라이버를 사용하여 연결할 수 있습니다.
