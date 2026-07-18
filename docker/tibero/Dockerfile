# Tibero 테스트용 Docker 이미지
#
# 필요한 파일:
#   - tibero6-bin-*.tar.gz 또는 tibero7-bin-*.tar.gz (Tibero 설치 파일)
#   - license.xml 또는 LICENSE (Tibero 라이선스 파일)
#
# 빌드 예시:
#   docker build -t sql2excel-tibero ./docker/tibero

FROM rockylinux:8

# 의존성 설치
RUN dnf install -y libaio libnsl net-tools procps glibc-langpack-en && \
    dnf clean all

# Tibero 설치 디렉토리
ENV TB_HOME=/tibero
ENV TB_SID=tibero
ENV TB_DB=tibero
ENV TB_USER=tibero
ENV TB_PASSWORD=tibero
ENV PATH=$TB_HOME/bin:$TB_HOME/client/bin:$PATH

# 설치 미디어 복사
# 실제 파일명에 맞게 Dockerfile을 수정하거나, 빌드 시 --build-arg로 전달하세요.
COPY tibero*-bin-*.tar.gz /tmp/tibero.tar.gz
COPY license* $TB_HOME/

# Tibero 압축 해제
RUN mkdir -p $TB_HOME /tibero/database && \
    tar -xzf /tmp/tibero.tar.gz -C $TB_HOME --strip-components=1 && \
    rm -f /tmp/tibero.tar.gz

# Tibero 환경 변수 설정 파일
RUN echo "export TB_HOME=$TB_HOME" >> /etc/profile && \
    echo "export TB_SID=$TB_SID" >> /etc/profile && \
    echo "export PATH=$PATH" >> /etc/profile

# 초기화 및 시작 스크립트
COPY init.sh /usr/local/bin/init.sh
RUN chmod +x /usr/local/bin/init.sh

EXPOSE 8629

CMD ["/usr/local/bin/init.sh"]
