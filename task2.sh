#!/bin/bash
mkdir -p "$HOME/OS_Project/search"

cat > "$HOME/OS_Project/search/names.txt" <<EOT
Ahmed
Rayan
Omar
Ahmed
Khalid
Rayan
Sara
EOT

REPORT="$HOME/OS_Project/search/report.txt"

echo "Files:" > "$REPORT"
find "$HOME/OS_Project" -type f -name "*.txt" >> "$REPORT"

echo "Matching lines:" >> "$REPORT"
grep -n "Rayan" "$HOME/OS_Project/search/names.txt" >> "$REPORT"

echo "First lines:" >> "$REPORT"
head -n 3 "$HOME/OS_Project/search/names.txt" >> "$REPORT"

echo "Last lines:" >> "$REPORT"
tail -n 3 "$HOME/OS_Project/search/names.txt" >> "$REPORT"

echo "Sorted names:" >> "$REPORT"
sort "$HOME/OS_Project/search/names.txt" >> "$REPORT"

echo "Unique names:" >> "$REPORT"
sort "$HOME/OS_Project/search/names.txt" | uniq >> "$REPORT"

echo "Total lines:" >> "$REPORT"
wc -l "$HOME/OS_Project/search/names.txt" >> "$REPORT"

echo "Rayan matches:"
grep -c "Rayan" "$HOME/OS_Project/search/names.txt"

cat "$REPORT"
