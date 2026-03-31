# OSS Audit — MySQL
### Open Source Software Capstone Project

| Field | Details |
|-------|---------|
| **Student Name** | Ayush Shukla |
| **Registration Number** | 24BAI10735 |
| **Course** | Open Source Software (OSS NGMC) |
| **Chosen Software** | MySQL |
| **License** | GPL v2 / Commercial (Dual License) |

---

## About This Project

This repository contains the five shell scripts for the **Open Source Audit** capstone project. The project is a structured audit of **MySQL** — one of the world's most widely used open-source relational database management systems.

The audit covers MySQL's origin story, its dual-licensing model, ethical questions around open source, its Linux footprint, its FOSS ecosystem, and a comparison against proprietary alternatives.

---

## Repository Structure

```
oss-audit-24BAI10735/
│
├── script1_system_identity.sh       # System welcome screen with OS info
├── script2_package_inspector.sh     # Check if MySQL is installed + philosophy note
├── script3_disk_auditor.sh          # Audit system directories for size & permissions
├── script4_log_analyzer.sh          # Analyze log files for keywords
├── script5_manifesto_generator.sh   # Generate a personal open source manifesto
│
└── README.md                        # This file
```

---

## Script Descriptions

### Script 1 — System Identity Report
Displays a formatted welcome screen showing the Linux distribution, kernel version, logged-in user, home directory, system uptime, current date/time, and the open-source license of the OS.

**Shell concepts used:** Variables, `echo`, command substitution `$()`, output formatting.

---

### Script 2 — FOSS Package Inspector
Checks whether MySQL is installed on the system using `dpkg`. If installed, it displays version and package details. Uses a `case` statement to print a philosophy note about several FOSS packages including MySQL, Apache, Git, Python, VLC, and Firefox.

**Shell concepts used:** `if-then-else`, `case` statement, `dpkg`, pipe with `grep`, `command -v`.

---

### Script 3 — Disk and Permission Auditor
Loops through a list of important system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`) and reports the permissions, owner, and disk usage of each. Also checks MySQL-specific directories (`/etc/mysql`, `/var/lib/mysql`, `/var/log/mysql`).

**Shell concepts used:** `for` loop, arrays, `ls -ld`, `du -sh`, `awk`, `cut`, `-d` directory test.

---

### Script 4 — Log File Analyzer
Reads a log file line by line and counts how many lines contain a specified keyword (default: `error`). Prints a summary and displays the last 5 matching lines. Accepts the log file path and keyword as command-line arguments. Includes a do-while style retry loop for empty files.

**Shell concepts used:** `while read` loop, `if-then`, counter variables, command-line arguments `$1` `$2`, `grep`, `tail`, `-f` and `-s` file tests.

---

### Script 5 — Open Source Manifesto Generator
Asks the user three interactive questions using `read`, then generates a personalised open source philosophy statement using string concatenation and saves it to a `.txt` file named after the current user.

**Shell concepts used:** `read` for user input, string concatenation, writing to file with `>` and `>>`, `date` command, alias concept (demonstrated via comment), `cat`.

---

## How to Run the Scripts on Linux

### Prerequisites
- A Linux system (Ubuntu 22.04 LTS recommended)
- Bash shell (pre-installed on all Linux systems)
- MySQL installed (for Scripts 2 and 3): `sudo apt install mysql-server`

### Step 1 — Clone the repository
```bash
git clone https://github.com/YOUR_USERNAME/oss-audit-24BAI10735.git
cd oss-audit-24BAI10735
```

### Step 2 — Make scripts executable
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

### Step 3 — Run each script

**Script 1 — System Identity Report:**
```bash
./script1_system_identity.sh
```

**Script 2 — FOSS Package Inspector:**
```bash
./script2_package_inspector.sh
```

**Script 3 — Disk and Permission Auditor:**
```bash
./script3_disk_auditor.sh
```

**Script 4 — Log File Analyzer:**
```bash
# Basic usage (defaults to /var/log/syslog, keyword: error)
./script4_log_analyzer.sh

# Custom log file and keyword
./script4_log_analyzer.sh /var/log/auth.log "failed"

# MySQL error log
./script4_log_analyzer.sh /var/log/mysql/error.log "error"
```

**Script 5 — Manifesto Generator:**
```bash
./script5_manifesto_generator.sh
# Follow the interactive prompts
```

---

## Dependencies

| Dependency | Purpose | Install Command |
|------------|---------|-----------------|
| `bash` | Run all scripts | Pre-installed |
| `mysql-server` | For Scripts 2 & 3 | `sudo apt install mysql-server` |
| `lsb-release` | Distro name in Script 1 | `sudo apt install lsb-release` |
| `coreutils` | `date`, `du`, `ls` etc. | Pre-installed |

---

## Notes
- All scripts have been written for **Ubuntu/Debian** Linux.
- Script 4 defaults to `/var/log/syslog` — this file may require `sudo` on some systems.
- Scripts must be run from a real Linux terminal, not Windows Command Prompt or PowerShell.

---

*Submitted for OSS NGMC Capstone Project | VIT | 2024-25*
