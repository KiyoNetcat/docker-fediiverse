FROM debian:stable-slim

RUN apt-get update && apt-get install -y \
  git \
  ca-certificates \
  python3-venv \
  libcairo2

# init project
RUN git clone -b main https://github.com/760ceb3b9c0ba4872cadf3ce35a7a494/fediiverse.git /app
WORKDIR /app
RUN python3 -m venv .venv
RUN . .venv/bin/activate && \
  pip install \
    python-multipart \
  && pip install -r requirements.txt

COPY start.sh /start
COPY setup.sh /setup
COPY build-nginx-configuration.sh /build-nginx-configuration
COPY refresh-secrets.sh /refresh-secrets

ENV FEDIIVERSE_ROOT_PATH=/data

EXPOSE 19827
EXPOSE 19829
EXPOSE 19830
CMD ["/start"]
