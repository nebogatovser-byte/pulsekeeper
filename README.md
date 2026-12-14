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
### HTTP Status Policy
- HTTP 2xx and 3xx responses are treated as OK.
- All other HTTP responses and request errors are treated as FAIL.
- Connection errors, DNS errors and timeouts are treated as FAIL.
- curl has a maximum execution time of 30 seconds.
- HTTP redirects are not followed automatically.
### Logging
### Scheduling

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
- Ubuntu Linux (tested on Ubuntu 26.04.1 LTS)
- Bash
- Git
- curl
- Nginx
- systemd
### Clone Repository
### Install Dependencies
### Configure Permissions
### Configure systemd
### Configure Nginx

## 6. Verification and Troubleshooting
### Verification
### Troubleshooting

## 7. Roadmap
