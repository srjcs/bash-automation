# Bash Automation — Linux Server Health Monitor

A Bash script that monitors the health of a Linux server and records the results in a log file.

## 🚀 Features

* Disk usage monitoring
* Memory usage monitoring
* CPU load monitoring
* SSH service monitoring
* Automatic warnings when thresholds are exceeded
* Timestamped health reports
* Persistent log file

## 🛠️ Technologies

* Linux / Ubuntu
* Bash
* AWS EC2
* SSH
* `df`, `free`, `awk`, `uptime`, `systemctl`, `tee`

## 📁 Project Structure

```text
bash-automation/
├── monitor.sh
├── README.md
├── logs/
│   └── health.log
└── screenshots/
```

## ▶️ Usage

Make the script executable:

```bash
chmod +x monitor.sh
```

Run:

```bash
./monitor.sh
```

View logs:

```bash
cat logs/health.log
```

## ⚠️ Monitoring Thresholds

| Check            | Warning    |
| ---------------- | ---------- |
| Disk usage       | ≥ 80%      |
| Available memory | < 200 MB   |
| CPU load         | ≥ 2        |
| SSH service      | Not active |

## ☁️ Environment

Tested on **Ubuntu Linux running on AWS EC2**.

## 📚 What I Practiced

* Bash scripting and automation
* Linux system monitoring
* Functions and conditional logic
* Pipes and command substitution
* `awk` text processing
* Log management
* Linux service management
* SSH and AWS EC2

## 👨‍💻 Author

**Sethuraj**
