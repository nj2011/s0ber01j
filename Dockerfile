FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1

# Ubuntu 24.04 ships glibc 2.39; the prebuilt `challenge` binary needs >= 2.38
# (Render's Python image is too old and fails with GLIBC_2.38 not found).
RUN apt-get update \
 && apt-get install -y --no-install-recommends python3 ca-certificates libstdc++6 \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY api.py challenge safari-26-ios.json ./
RUN chmod +x challenge

CMD ["python3", "api.py"]
