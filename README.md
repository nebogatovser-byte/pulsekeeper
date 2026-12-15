# Pulsekeeper

## 1. Project Overview
**Pulsekeeper** is a personal DevOps project focused on
building a website availability monitoring service.
**Disclaimer:** this project is not affiliated with the commercial service Pulsekeep.
The current implementation checks a target URL using Bash and curl,
records the results in a log file, and publishes the latest status
on an Nginx web page.
The planned direction is to support multiple addresses and ports, store monitoring results in PostgreSQL, and expose metrics for Prometheus.

## 2. Architecture
### How It Works
1. `pulsekeeper.timer` triggers `pulsekeeper.service` every minute.
2. `pulsekeeper.service` runs the Bash monitoring script as the `user` account and passes the target URL as an argument.
3. The script checks whether the URL argument was provided, then sends an HTTP request using `curl` with a 30-second timeout.
4. The script retrieves the HTTP response code and total request time. HTTP 2xx and 3xx responses are classified as `OK`; all other responses and request errors are classified as `FAIL`.
5. Detailed `curl` error messages are appended to the log file with an `ERROR` prefix. The monitoring result, including the timestamp, status, and response time, is also appended to the log.
6. The same monitoring result overwrites `index.html`, which is served by Nginx over HTTP.
### HTTP Status Policy
- HTTP 2xx responses are classified as `OK`.
- HTTP 3xx responses are also classified as `OK`.
- HTTP 4xx and 5xx responses are classified as `FAIL`.
- HTTP redirects are not followed automatically. The script evaluates the response from the original URL.
- If no HTTP response code is received, for example due to a DNS or connection error, `curl` returns `000`, which the script classifies as `FAIL`.
- Each request has a maximum execution time of 30 seconds, enforced by `--max-time 30`.
### Logging
- Monitoring results are appended to `/var/log/pulsekeeper/keeper.log`. Previous entries are preserved.
- Each result entry contains a timestamp, monitoring status (`OK` or `FAIL`), and total request time in seconds.
- Error messages from `curl` are captured in a temporary file (`/tmp/pulsekeeper_curl_err`) and appended to the main log with an `ERROR` prefix.
- The status file `/var/www/html/pulsekeeper/index.html` is overwritten on each run with the latest monitoring result.
### Scheduling
- `pulsekeeper.timer` is configured to trigger the monitoring service once every minute using the `OnCalendar` directive.
- The timer activates `pulsekeeper.service`. Both units share the same base name, so systemd associates them automatically.
- `pulsekeeper.service` uses the `Type=oneshot` setting. It runs the monitoring script once and exits after execution.
- The timer is enabled to start automatically at system boot.

## 3. Features
### Implemented
- Accepts a target URL as a command-line argument.
- Checks website availability using `curl`.
- Evaluates the HTTP response code and measures the total request time.
- Treats HTTP responses with 2xx and 3xx status codes as `OK`.
- Treats all other HTTP responses and request errors as `FAIL`.
- Limits each request to 30 seconds.
- Returns exit code `0` for `OK` and `1` for `FAIL`.
### Planned
- Support monitoring multiple URLs and TCP ports.
- Store monitoring results in PostgreSQL.
- Expose monitoring metrics for Prometheus.
- Implement a monitoring dashboard.

## 4. Technology Stack
### Platform
- Ubuntu Linux 26.04.1 LTS
### Implemented Technologies
- Bash
- curl
- systemd
- Nginx
### Planned Technologies
- Python
- PostgreSQL
- Prometheus
### Development Tools
- Git

## 5. Installation and Deployment
### Requirements
- Ubuntu Linux 26.04.1 LTS (tested).
- A user account with sudo privileges.
- Bash and systemd (included with Ubuntu).
- Git.
- curl.
- Nginx.
### Install Dependencies
Update the package lists and install the required packages:
```bash
sudo apt update
sudo apt install -y git curl nginx
```
### Clone Repository
Clone the public repository using HTTPS:
```bash
git clone https://github.com/nebogatovser-byte/pulsekeeper.git
cd pulsekeeper
```
HTTPS allows cloning a public repository without SSH authentication. SSH access requires an authorized SSH key.
### Configure Permissions
Create the directories required for monitoring logs and the status page:
```bash
sudo mkdir -p /var/log/pulsekeeper
sudo mkdir -p /var/www/html/pulsekeeper
```
Set the directory ownership to the user running the monitoring service:
```bash
SERVICE_USER="$(id -un)"
SERVICE_GROUP="$(id -gn)"

sudo chown -R "$SERVICE_USER:$SERVICE_GROUP" /var/log/pulsekeeper
sudo chown -R "$SERVICE_USER:$SERVICE_GROUP" /var/www/html/pulsekeeper
```
Set directory permissions:
```bash
sudo chmod 700 /var/log/pulsekeeper
sudo chmod 755 /var/www/html/pulsekeeper
```
The monitoring service runs as user, allowing it to write monitoring results to both directories. Nginx can read the status page.
### Configure systemd
### Configure Nginx

## 6. Verification and Troubleshooting
### Verification
### Troubleshooting

## 7. Roadmap
