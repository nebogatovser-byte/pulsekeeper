# pulsekeeper

**Pulsekeeper** is a learning project: a service that monitors websites and displays their status.
**Disclaimer:** this project is not affiliated with the commercial service Pulsekeep.

## Status
* **Environment:** Ubuntu 26.04.1 LTS virtual machine.
* **Installed tools:**
  * `curl` (8.18.0)
  * `python3` (3.14.4)
  * `git` (2.53.0)
* SSH connection to GitHub has been set up.
* **The service itself:** not implemented yet.
* **Next step:** write the first Bash script to check an address.

## Idea

The service will check a list of addresses and ports every N seconds, write the results to PostgreSQL, show a status page, and expose metrics for Prometheus.

## Stack

**Now:**
* **Language:** Bash

**Later:**
* **Database:** PostgreSQL
* **Monitoring:** Prometheus
* **Language:** Python

## How to reproduce

### Requirements

- A Linux machine with Bash (tested on Ubuntu 26.04.1 LTS).
- `git`, `curl`, and `python3` installed.

Verify the tools:

```bash
git --version
curl --version
python3 --version
```

Each command should print a version. If a tool is missing, install it with `apt`.

```bash
sudo apt update
sudo apt install git curl python3
```

### Clone the repository

Use the HTTPS URL — it works for a public repository without an SSH key:

```bash
git clone https://github.com/nebogatovser-byte/pulsekeeper.git
cd pulsekeeper
```

### Verify

Check that the clone succeeded and you are inside the project:

```bash
ls -la
```

You should see this `README.md` and the other project files.

Optional — confirm the remote points at GitHub:

```bash
git remote -v
```

The output should contain `https://github.com/nebogatovser-byte/pulsekeeper.git`.
