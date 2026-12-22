FROM python:3.15-alpine@sha256:13776e2caf0d34b5e76aedb7cec8682d4912b694e2cfda15ec7391124c1d211b
WORKDIR /app
COPY game.py tmdb.py stats.py server.py ./
COPY static ./static
RUN mkdir /data && chown nobody:nobody /data
ENV PYTHONUNBUFFERED=1 PORT=8000 METRICS_PORT=8001 DATA_DIR=/data
VOLUME /data
USER nobody
EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=5s CMD wget -qO- http://127.0.0.1:8000/ >/dev/null || exit 1
CMD ["python", "server.py"]
