# pulsekeeper v.1.0

**Pulsekeeper** - myself study service monitoring and status page.

## Idea

Service one time in N sec checks list addresses and ports, writes results in PostgreSQL, and show status page, and get metrics for Prometheus.

## Stack

* Date 26.11.2026
**Language** - Bash
* Later:
 * **Database** - PostgreSQL;
 * **Monitoring** - Prometheus;
 * **Language** - Python.

## Install and start

1. Clone this repository:
   ```bash
   git clone git@github.com:nebogatovser-byte/puslekeeper.git
   cd pulsekeeper
   ```

2. Install requirements:
   ```bash
   # example for Python
   pip install -r requirements.txt
   ```

3. Настройте переменные окружения:
   ```bash
   cp .env.example .env
   ```

4. Start project:
   ```bash
   python main.py
   ```
