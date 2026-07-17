# Sentinel Dashboard Deployment

## Build

Run from the repository root:

```bash
mvn -pl sentinel-dashboard -am -DskipTests package
```

The executable jar is generated at:

```text
sentinel-dashboard/target/sentinel-dashboard.jar
```

## Server Files

Copy these files into the same server directory:

```text
sentinel-dashboard.jar
sentinel-dashboard.env
nginx-sentinel-dashboard.conf.example
start-sentinel-dashboard.sh
stop-sentinel-dashboard.sh
```

Create the environment file:

```bash
cp sentinel-dashboard.env.example sentinel-dashboard.env
```

Edit `sentinel-dashboard.env` for the target server:

```bash
SERVER_PORT=8858
SERVER_ADDRESS=127.0.0.1
SERVER_FORWARD_HEADERS_STRATEGY=framework
SENTINEL_AUTH_USERNAME=sentinel
SENTINEL_AUTH_PASSWORD=change-me
NACOS_ADDR=127.0.0.1:8848
NACOS_NAMESPACE=
NACOS_USERNAME=
NACOS_PASSWORD=
```

`SERVER_ADDRESS=127.0.0.1` is recommended when Nginx is installed on the
same server. Use `SERVER_ADDRESS=0.0.0.0` only when you need direct access
from another host.

## Start And Stop

```bash
chmod +x start-sentinel-dashboard.sh stop-sentinel-dashboard.sh
./start-sentinel-dashboard.sh
./stop-sentinel-dashboard.sh
```

Open:

```text
http://127.0.0.1:8858
```

## Nginx Reverse Proxy

Copy the Nginx template and replace `sentinel.example.com` plus the
certificate paths:

```bash
cp nginx-sentinel-dashboard.conf.example /etc/nginx/conf.d/sentinel-dashboard.conf
vi /etc/nginx/conf.d/sentinel-dashboard.conf
nginx -t
systemctl reload nginx
```

Then open:

```text
https://sentinel.example.com
```

Do not access the dashboard as `https://server-ip:8858`; port `8858` is
plain HTTP and should stay behind the proxy.

## Runtime Override

The jar also supports direct command-line overrides:

```bash
java -Xms256m -Xmx512m -jar sentinel-dashboard.jar \
  --server.port=8858 \
  --server.address=127.0.0.1 \
  --server.forward-headers-strategy=framework \
  --nacos.addr=127.0.0.1:8848 \
  --nacos.namespace= \
  --nacos.username=nacos \
  --nacos.password=your-password \
  --auth.username=sentinel \
  --auth.password=your-password
```
