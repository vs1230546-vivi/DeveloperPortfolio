
#!/bin/bash

# Author: Vipul Sharma
# Roll Number: 2601730214
# Purpose: Generate System Information Report

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Author: Vipul Sharma"
echo "Roll Number: 2601730214"
echo "Date: $(date)"

echo ""
echo "----------- CPU INFORMATION -------------"

powershell.exe -NoProfile -Command '
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
"CPU Model: $($cpu.Name)"
"Number of Cores: $($cpu.NumberOfCores)"
'

echo ""
echo "----------- MEMORY INFORMATION ----------"

powershell.exe -NoProfile -Command '
$os = Get-CimInstance Win32_OperatingSystem
$total = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
$free = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
"Total Memory: $total GB"
"Used Memory: $([math]::Round($total-$free,2)) GB"
'

echo ""
echo "----------- TOP 3 PROCESSES -------------"

powershell.exe -NoProfile -Command '
Get-Process |
Sort-Object CPU -Descending |
Select-Object -First 3 Id, ProcessName, CPU |
Format-Table -AutoSize
'

echo ""
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
