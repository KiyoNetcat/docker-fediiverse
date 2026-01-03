# docker-fediiverse

## Initial Setup

```
docker compose run --rm -it server /setup
```

Keep the log location as its default, as by default it gets mounted into both the server and nginx containers.

Make sure you own a domain name that you can create subdomains on.

As per [the official instructions](https://github.com/760ceb3b9c0ba4872cadf3ce35a7a494/fediiverse/blob/main/docs/hosting/setup-instructions.md#part-2-ssl-and-nginx), you'll need to **run nginx container either alone or in front of** other HTTPS services. If you have anything else currently running on port `:443`, you'll need to bind it to another port and configure fediiverse to send non-3DS traffic to that address. **Keep in mind that the container sees localhost as itself, not as your host!**

## Running

```
docker compose up -d
```

## Build Nginx Configuration

```
docker compose run --rm -it server /build-nginx-configuration
```

## Refresh Secrets

```
docker compose run --rm -it server /refresh-secrets 
```
