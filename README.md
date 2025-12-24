# Project 5 – Linux SysAdmin Automation

## 📌 Description
This project is a **Linux system audit and automation script** written in Bash.  
It collects key system information, generates structured reports, and helps administrators quickly understand the state of a Linux server.

The project is designed to simulate **real SysAdmin tasks**, focusing on automation, reporting, and maintainability.

---

## ⚙️ Features
- System information (hostname, kernel, uptime)
- CPU, memory, and disk usage
- Active users and recent logins
- Critical services status (SSH, cron)
- Open ports overview
- Automatic report generation
- Structured project layout
- Logging system for execution tracking
- Optional PDF report generation (Pandoc)

---

## 🧰 Tech Stack
- **Bash**
- **Linux**
- Core utilities: `uname`, `uptime`, `free`, `df`, `who`, `last`, `systemctl`, `ss`
- Optional: `pandoc` for PDF export

---

## 📂 Project Structure
project5_sysadmin_automation/
├── system_audit.sh
├── reports/
├── logs/
├── README.md

---


> Note: `reports/` and `logs/` are ignored in GitHub using `.gitignore`.

---

## ▶️ Usage

Give execution permissions:
```bash
chmod +x system_audit.sh

