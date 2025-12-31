#!/bin/bash

# ========================================
# PERULANGAN WHILE - Shell Script
# File: 02_while.sh
# ========================================

echo "======================================"
echo "     PERULANGAN WHILE LOOP            "
echo "======================================"
echo ""

# ========================================
# CARA 1: WHILE dengan Counter Sederhana
# ========================================
echo "📌 CARA 1: WHILE dengan Counter"
echo "─────────────────────────────────────"
echo "Menampilkan angka 1-10:"
counter=1
while [ $counter -le 10 ]
do
    echo "Angka: $counter"
    ((counter++))
done
echo ""

# ========================================
# CARA 2: WHILE dengan Kondisi
# ========================================
echo "📌 CARA 2: WHILE dengan Kondisi"
echo "─────────────────────────────────────"
echo "Loop sampai angka genap > 15:"
angka=1
while [ $angka -le 15 ] || [ $((angka % 2)) -ne 0 ]
do
    echo "Angka saat ini: $angka"
    ((angka++))
done
echo "✅ Berhenti di: $angka (genap & > 15)"
echo ""

# ========================================
# CARA 3: WHILE dengan Multiple Conditions
# ========================================
echo "📌 CARA 3: WHILE Multiple Conditions"
echo "─────────────────────────────────────"
echo "Hitung kelipatan 3 sampai 30:"
num=3
while [ $num -le 30 ] && [ $num -ge 0 ]
do
    echo -n "$num "
    ((num+=3))
done
echo ""
echo ""

# ========================================
# CARA 4: WHILE dengan Read Input
# ========================================
echo "📌 CARA 4: WHILE Read Input (Simulasi)"
echo "─────────────────────────────────────"
echo "Simulasi input password (3x percobaan):"
percobaan=0
password_benar="rahasia123"
input_user=""

while [ $percobaan -lt 3 ] && [ "$input_user" != "$password_benar" ]
do
    ((percobaan++))
    # Simulasi input
    if [ $percobaan -eq 1 ]; then
        input_user="salah"
        echo "Percobaan $percobaan: salah"
    elif [ $percobaan -eq 2 ]; then
        input_user="rahasia123"
        echo "Percobaan $percobaan: rahasia123"
    fi
done

if [ "$input_user" == "$password_benar" ]; then
    echo "✅ Password benar! Login berhasil."
else
    echo "❌ Password salah 3x. Akses ditolak."
fi
echo ""

# ========================================
# CARA 5: Infinite Loop dengan Break
# ========================================
echo "📌 CARA 5: Infinite Loop (Controlled)"
echo "─────────────────────────────────────"
echo "Loop tak terbatas dengan break:"
hitung=1
while true
do
    echo "Iterasi: $hitung"
    ((hitung++))
    
    if [ $hitung -gt 5 ]; then
        echo "Break! Keluar dari loop."
        break
    fi
done
echo ""

# ========================================
# CARA 6: WHILE dengan Arithmetic
# ========================================
echo "📌 CARA 6: WHILE Arithmetic Expression"
echo "─────────────────────────────────────"
echo "Pangkat 2 sampai < 1000:"
nilai=2
while ((nilai < 1000))
do
    echo -n "$nilai "
    ((nilai *= 2))
done
echo ""
echo ""

# ========================================
# CONTOH PRAKTIS: Validasi Input
# ========================================
echo "📌 BONUS: Validasi Input Angka"
echo "─────────────────────────────────────"
echo "Meminta angka 1-10 (simulasi):"
input=0
iterasi=0

while [ $input -lt 1 ] || [ $input -gt 10 ]
do
    ((iterasi++))
    # Simulasi input
    if [ $iterasi -eq 1 ]; then
        input=15
        echo "Input: $input (invalid, harus 1-10)"
    elif [ $iterasi -eq 2 ]; then
        input=0
        echo "Input: $input (invalid, harus 1-10)"
    else
        input=7
        echo "Input: $input (valid!)"
    fi
done

echo "✅ Input diterima: $input"
echo ""

echo "======================================"
echo "✅ Selesai - Perulangan WHILE"
echo "======================================"
