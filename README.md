# Linux System Utility Toolkit

A suite of shell scripts designed to automate key Unix/Linux system administration tasks, check resource health limits, run process control loops, create compressed archive backups, and analyze potential local file permission exploits.

## Components
- **`disk_monitor.sh`**: Scans mounts, alerts if thresholds exceed 80%, and identifies the top 10 space-consuming elements.
- **`system_diagnostics.sh`**: Provides instant hardware state info (CPU loads, RAM totals, local network adapters, and ping tests).
- **`process_manager.sh`**: Interactive process search and filter utility. Terminates processes safely with PID verification.
- **`backup_utility.sh`**: Archives directories to tar.gz files, and automatically deletes old backups past a retention limit.
- **`user_audit.sh`**: Audits active sessions, groups, and identifies world-writable file permission hazards.
- **`toolkit.sh`**: Centralized interactive selector shell dashboard providing an interface to access all tools.

## Getting Started

### Installation
Clone this repository and navigate to the directory:
```bash
cd projects/linux-system-utility-toolkit/
```

Make all scripts executable:
```bash
chmod +x *.sh
```

### Usage
Start the dashboard runner:
```bash
./toolkit.sh
```

Or execute individual utilities directly:
```bash
./disk_monitor.sh /Users/saiaakash
./system_diagnostics.sh
./backup_utility.sh ./src ./backups 3
```
