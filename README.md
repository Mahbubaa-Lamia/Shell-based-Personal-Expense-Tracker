

# 💰 Advanced Personal Expense Tracker

A powerful terminal-based Personal Expense Tracker built with **Bash scripting**.
This project demonstrates real-world **Operating System (OS) concepts**, including process management, file security, signal handling, and GUI integration using Zenity.

---

## ✨ Key Features

* 📅 **Add Expenses (Hybrid GUI):** Interactive form with calendar support and input validation using Regex.
* 📋 **View & Formatting:** Clean, column-aligned display using `awk`.
* 🔍 **Search System:** Keyword-based search for fast filtering of records.
* 🗑️ **Record Management:** Delete specific entries using `sed` by line ID.
* 🔢 **Sorting Feature:** Sort expenses from highest to lowest amount in real-time.
* 📊 **Monthly Analytics:** Automatic financial summary using `awk`.
* ⚙️ **Process Tracking:** Displays active script PID for monitoring execution.
* 🛡️ **Security Control:** File permissions enforced using `chmod 600`.
* 📂 **Export & Logging:** Export data to CSV and maintain system audit logs.
* 💾 **Backup System:** Auto-generated timestamped backups for data recovery.
* ⚡ **Signal Handling:** Graceful termination using `trap (SIGINT)` for Ctrl+C handling.

---

## 🎯 Project Impact

This project simulates how real-world financial tracking systems operate at the system level.
It demonstrates how **core OS concepts can be applied in practical software development**, combining automation, security, and user interaction in a single tool.

---

## 🧠 OS Concepts Implemented

| Concept            | Implementation                         |
| ------------------ | -------------------------------------- |
| Process Management | Tracking active process using `$$`     |
| Signal Handling    | `trap` for safe exit (SIGINT handling) |
| File Security      | `chmod 600` for restricted access      |
| Stream Editing     | `sed` for record deletion              |
| Data Processing    | `awk` for analytics & formatting       |
| I/O Redirection    | Error handling using `2>/dev/null`     |

---

## 📁 Project Structure

```
expense-tracker.sh      → Main Bash script  
expenses.txt            → Secure database file  
backups/                → Restore point backups  
activity.log           → System activity log  
expenses_export.csv    → Exported financial data  
```

---

## 🚀 How to Run

### 🖥️ Linux / Ubuntu (Recommended)

```bash
sudo apt update && sudo apt install zenity -y
chmod +x expense-tracker.sh
./expense-tracker.sh
```

---

### 🪟 Windows (WSL / Git Bash)

```bash
bash expense-tracker.sh
```

---

## 📝 Data Format

```
YYYY-MM-DD,Category,Amount,Description
```

Example:

```
2026-01-10,Food,250,Lunch
```

---

## 🛠️ Requirements

* Bash 4+
* Zenity (for GUI support)
* Linux / WSL environment

---

## 🌍 Use Cases

* Personal budget tracking
* OS & Bash scripting learning project
* File system security demonstration
* Student-level system automation project

---

## 🙌 Author

Created by **Mahbubaa Lamia**
To demonstrate advanced shell scripting, OS concepts, and practical system automation skills.

💡 **Safe. Secure. System-Driven.**

