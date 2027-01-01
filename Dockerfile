FROM python:3.15-slim@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    CYBEREDITOR_STORAGE=/data

WORKDIR /app

COPY src /app/src
COPY web /app/web
COPY control_plane.py /app/control_plane.py

RUN addgroup --system cybereditor \
    && adduser --system --ingroup cybereditor cybereditor \
    && mkdir -p /data \
    && chown -R cybereditor:cybereditor /app /data

USER cybereditor
EXPOSE 8765

CMD ["python", "control_plane.py", "--host", "0.0.0.0", "--port", "8765"]
