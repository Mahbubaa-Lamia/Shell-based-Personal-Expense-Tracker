#!/bin/bash

# --- Configuration & OS Setup ---
DATA_FILE="expenses.txt"
LOG_FILE="activity.log"
BACKUP_DIR="backups"
EXPORT_FILE="expenses_export.csv"

# [OS Concept: Signal Handling] - handles Ctrl+C gracefully
trap "echo -e '\n\n🔴 Process Interrupted by User. Closing safely...'; exit" SIGINT

# Initializing files and permissions
touch "$DATA_FILE" "$LOG_FILE"
chmod 600 "$DATA_FILE" "$LOG_FILE" 2>/dev/null
HAS_ZENITY=$(command -v zenity)

# --- Functions ---

display_greeting() {
    clear
    echo -e "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo -e "⚙️  SYSTEM PROCESS ID (PID): $$"
    echo -e "🕒 SERVER TIME: $(date '+%Y-%m-%d %H:%M:%S')"
    echo -e "👤 USER: $USER"
    echo -e "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n"
}

check_resources() {
    if [ -f "$DATA_FILE" ]; then
        size=$(du -b "$DATA_FILE" | cut -f1)
        count=$(wc -l < "$DATA_FILE")
        echo -e "📊 [RESOURCE MONITOR] Storage: $size Bytes | Records: $count"
    fi
}

add_expense() {
    if [ -n "$HAS_ZENITY" ]; then
        form_data=$(zenity --forms --title="Add Expense" --text="Enter Details" \
            --add-calendar="Date" --add-entry="Category" --add-entry="Amount" --add-entry="Description" \
            --forms-date-format="%Y-%m-%d" 2>/dev/null)
        [ -z "$form_data" ] && return
        date=$(echo "$form_data" | cut -d'|' -f1)
        category=$(echo "$form_data" | cut -d'|' -f2)
        amount=$(echo "$form_data" | cut -d'|' -f3)
        desc=$(echo "$form_data" | cut -d'|' -f4)
    else
        read -p "📅 Date (YYYY-MM-DD): " date
        read -p "📂 Category: " category
        read -p "💰 Amount: " amount
        read -p "📝 Description: " desc
    fi

    # [OS Concept: Input Validation]
    if ! [[ "$amount" =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
        [ -n "$HAS_ZENITY" ] && zenity --error --text="Invalid Amount! Use numbers only." 2>/dev/null || echo "❌ Error: Invalid Amount."
        return
    fi

    if [[ -n "$date" && -n "$amount" ]]; then
        echo "$date,$category,$amount,$desc" >> "$DATA_FILE"
        echo "$(date): SUCCESS - Added $amount" >> "$LOG_FILE"
        [ -n "$HAS_ZENITY" ] && zenity --info --text="Expense Added!" --timeout=2 2>/dev/null
    fi
}

view_all_records() {
    echo -e "\n📋 EXPENSE DATABASE:"
    echo "--------------------------------------------------------------------------"
    printf "%-5s | %-12s | %-15s | %-10s | %-20s\n" "ID" "DATE" "CATEGORY" "AMOUNT" "DESCRIPTION"
    echo "--------------------------------------------------------------------------"
    awk -F',' '{printf "%-5s | %-12s | %-15s | %-10s | %-20s\n", NR, $1, $2, $3, $4}' "$DATA_FILE"
    echo "--------------------------------------------------------------------------"
}

# [OS Concept: Stream Editing with sed]
delete_record() {
    view_all_records
    read -p "🗑️ Enter the ID (Line Number) to delete: " id
    if sed -n "${id}p" "$DATA_FILE" > /dev/null 2>&1; then
        sed -i "${id}d" "$DATA_FILE"
        echo "✅ Record $id deleted successfully."
        echo "$(date): DELETE - Record $id removed" >> "$LOG_FILE"
    else
        echo "❌ Invalid ID."
    fi
}

# [OS Concept: Sorting]
sort_records() {
    echo -e "\n📊 Records Sorted by Amount (Highest First):"
    echo "--------------------------------------------------------------------------"
    sort -t, -k3 -nr "$DATA_FILE" | awk -F',' '{printf "%-12s | %-15s | %-10s | %-20s\n", $1, $2, $3, $4}'
    echo "--------------------------------------------------------------------------"
}

search_expense() {
    read -p "🔍 Keyword to search: " key
    grep -i "$key" "$DATA_FILE" | awk -F',' '{printf "%-12s | %-15s | %-10s | %-20s\n", $1, $2, $3, $4}' || echo "❌ No match."
}

view_summary() {
    summary=$(awk -F, '{split($1,d,"-"); m=d[1]"-"d[2]; sum[m]+=$3} END {for(i in sum) printf "%s: %.2f TK\n", i, sum[i]}' "$DATA_FILE")
    [ -n "$HAS_ZENITY" ] && zenity --info --title="Summary" --text="$summary" 2>/dev/null || echo -e "\n📈 SUMMARY:\n$summary"
}

backup_system() {
    mkdir -p "$BACKUP_DIR"
    b_file="$BACKUP_DIR/backup_$(date +%Y%m%d_%H%M%S).txt"
    cp "$DATA_FILE" "$b_file"
    echo "✅ Backup saved: $b_file"
    echo "$(date): BACKUP created" >> "$LOG_FILE"
}

# --- Main Menu ---
while true; do
    display_greeting
    check_resources
    echo "1) ➕ Add Expense       2) 📋 View All Records"
    echo "3) 🔍 Search Records    4) 📉 Monthly Stats"
    echo "5) 🗑️  Delete Record    6) 🔢 Sort by Amount"
    echo "7) 💾 System Backup     8) 📤 Export to CSV"
    echo "9) ❌ Exit System"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    read -p "Action [1-9]: " ch

    case $ch in
        1) add_expense ;;
        2) view_all_records ;;
        3) search_expense ;;
        4) view_summary ;;
        5) delete_record ;;
        6) sort_records ;;
        7) backup_system ;;
        8) cp "$DATA_FILE" "$EXPORT_FILE" && echo "📤 Exported to $EXPORT_FILE" ;;
        9) echo "🔴 Terminating PID $$..."; sleep 1; exit 0 ;;
        *) echo "❌ Invalid Choice!" ;;
    esac
    read -p "Press Enter to continue..."
done