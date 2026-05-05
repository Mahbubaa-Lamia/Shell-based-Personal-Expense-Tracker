

# 💰 Advanced Personal Expense Tracker 

A powerful terminal-based **Personal Expense Tracker** written in **Bash**. This tool helps you manage financial records while demonstrating advanced **Operating System (OS)** principles, featuring **GUI (Zenity)** integration and robust signal handling.

## ✨ Features

- 📅 **Add Expenses (Hybrid GUI):** Graphical form with a calendar for date selection and **Regex-based Input Validation**.
- 📋 **View & Table Formatting:** Professional column-aligned display of records using `awk`.
- 🔍 **Search Engine:** Keyword-based search to filter records instantly within the file system.
- 🗑️ **Record Management:** Specific record deletion using **Stream Editing (sed)** by line ID.
- 🔢 **Data Sorting:** Real-time sorting feature to view expenses from highest to lowest amount.
- 📊 **Monthly Summary:** Financial analytics and pop-up summaries calculated via `awk`.
- ⚙️ **Process Monitoring:** Displays the unique **Process ID (PID)** of the active script execution.
- 🛡️ **Data Security:** Automated file permissions (`chmod 600`) to ensure strict access control.
- 📂 **Export & Logging:** Export to CSV and maintain a system `activity.log` for **OS Auditing**.
- 💾 **Backup System:** Creates secure, timestamped backups (Restore Points) in a dedicated directory.
- ⚡ **Signal Handling:** Implements **Trap** signals to handle `Ctrl+C` (SIGINT) for graceful termination.

## 📁 File Structure

- `expense-tracker.sh` – Main hybrid shell script.
- `expenses.txt` – Secure flat-file database (Restricted Access).
- `backups/` – Directory for system restore points.
- `activity.log` – System audit trail tracking all actions.
- `expenses_export.csv` – Exported CSV file for external use.

## 🧠 OS Concepts Implemented

| Concept | Implementation |
| :--- | :--- |
| **Process Management** | Tracking active **PID ($$)** and handling lifecycle events. |
| **Signal Handling** | Using `trap` to capture **SIGINT** signals for safe exit. |
| **File System Security** | Mandatory **chmod 600** to enforce the Principle of Least Privilege. |
| **Stream Editing** | Using `sed -d` for targeted data removal without opening the file. |
| **Resource Monitoring** | Real-time monitoring of file size (Storage) and record counts. |
| **I/O Redirection** | Redirecting standard error (`2>/dev/null`) for a professional UI. |

## 🚀 How to Run

### 🖥️ Linux/Ubuntu (Recommended)
```bash
# Install Zenity if not present
sudo apt update && sudo apt install zenity -y

# Grant execution permission and run
chmod +x expense-tracker.sh
./expense-tracker.sh
```

### 🪟 Windows (using Git Bash or WSL)
```bash
bash expense-tracker.sh
```

## 📖 Usage Overview

### ➕ Add & Validate
- Opens a **Zenity GUI** form.
- Validates the "Amount" field to prevent non-numeric system errors.

### 🔍 Search & Sort
- **Search:** Find specific entries by category, date, or note.
- **Sort:** Automatically ranks your expenses to identify high-spending areas.

### 🗑️ Delete & Backup
- **Delete:** View records to get an ID, then use the Delete option to remove it via `sed`.
- **Backup:** One-click system snapshot for data redundancy.

## 📝 Data Format
Each record is stored as: `YYYY-MM-DD,Category,Amount,Description`

## 🛠️ Requirements
- **Bash 4+**
- **Zenity** (Required for GUI features)
- Unix-based environment (Ubuntu/WSL).

## 🙌 Author
Created by **Mahbubaa Lamia** to demonstrate advanced shell automation, data security, and **Operating System principles**.

---
**Safe. Secure. Scripted.** 🚀

---

