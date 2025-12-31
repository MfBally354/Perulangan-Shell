#!/bin/bash

# ========================================
# BREAK & CONTINUE - Shell Script
# File: 04_break_continue.sh
# ========================================

echo "======================================"
echo "     BREAK & CONTINUE                 "
echo "======================================"
echo ""
echo "💡 BREAK: keluar dari loop"
echo "💡 CONTINUE: skip ke iterasi berikutnya"
echo ""

# ========================================
# BREAK - Keluar dari Loop
# ========================================
echo "📌 BREAK - Keluar dari Loop"
echo "─────────────────────────────────────"

echo "Contoh 1: Break saat angka = 5"
for i in {1..10}
do
    if [ $i -eq 5 ]; then
        echo "❌ Break di angka $i! Keluar dari loop."
        break
    fi
    echo "Angka: $i"
done
echo ""

echo "Contoh 2: Break dengan WHILE"
counter=1
while true
do
    echo "Counter: $counter"
    ((counter++))
    
    if [ $counter -gt 5 ]; then
        echo "❌ Counter > 5, Break!"
        break
    fi
done
echo ""

echo "Contoh 3: Cari angka pertama habis dibagi 7"
for num in {50..100}
do
    if [ $((num % 7)) -eq 0 ]; then
        echo "✅ Ketemu! $num habis dibagi 7"
        break
    fi
    echo -n "$num "
done
echo ""
echo ""

# ========================================
# CONTINUE - Skip Iterasi
# ========================================
echo "📌 CONTINUE - Skip Iterasi"
echo "─────────────────────────────────────"

echo "Contoh 1: Skip angka genap (1-10)"
for i in {1..10}
do
    if [ $((i % 2)) -eq 0 ]; then
        continue  # skip angka genap
    fi
    echo "Angka ganjil: $i"
done
echo ""

echo "Contoh 2: Skip kelipatan 3"
for i in {1..15}
do
    if [ $((i % 3)) -eq 0 ]; then
        continue  # skip kelipatan 3
    fi
    echo -n "$i "
done
echo ""
echo ""

echo "Contoh 3: CONTINUE dengan WHILE"
num=0
while [ $num -lt 10 ]
do
    ((num++))
    
    if [ $num -eq 5 ]; then
        echo "⏭️  Skip angka $num"
        continue
    fi
    
    echo "Proses angka: $num"
done
echo ""

# ========================================
# KOMBINASI BREAK & CONTINUE
# ========================================
echo "📌 KOMBINASI BREAK & CONTINUE"
echo "─────────────────────────────────────"

echo "Contoh: Proses 1-20, skip genap, stop di 15"
for i in {1..20}
do
    # Skip angka genap
    if [ $((i % 2)) -eq 0 ]; then
        continue
    fi
    
    # Break jika > 15
    if [ $i -gt 15 ]; then
        echo "❌ Break di $i (> 15)"
        break
    fi
    
    echo "✅ Proses: $i"
done
echo ""

# ========================================
# NESTED LOOP dengan BREAK
# ========================================
echo "📌 NESTED LOOP dengan BREAK"
echo "─────────────────────────────────────"

echo "Cari pasangan angka yang jumlahnya = 10:"
found=0

for i in {1..10}
do
    for j in {1..10}
    do
        if [ $((i + j)) -eq 10 ]; then
            echo "✅ Ketemu: $i + $j = 10"
            found=1
            break  # keluar dari inner loop
        fi
    done
    
    if [ $found -eq 1 ]; then
        break  # keluar dari outer loop
    fi
done
echo ""

# ========================================
# NESTED LOOP dengan CONTINUE
# ========================================
echo "📌 NESTED LOOP dengan CONTINUE"
echo "─────────────────────────────────────"

echo "Tabel perkalian (skip kelipatan 5):"
for i in {1..5}
do
    for j in {1..5}
    do
        hasil=$((i * j))
        
        # Skip jika hasil kelipatan 5
        if [ $((hasil % 5)) -eq 0 ]; then
            continue
        fi
        
        echo -n "$i×$j=$hasil  "
    done
    echo ""
done
echo ""

# ========================================
# CONTOH PRAKTIS: Validasi Input
# ========================================
echo "📌 BONUS: Validasi & Error Handling"
echo "─────────────────────────────────────"

echo "Proses angka 1-10 (skip 5, break di error):"
for num in {1..10}
do
    # Skip angka 5
    if [ $num -eq 5 ]; then
        echo "⏭️  Skip angka $num"
        continue
    fi
    
    # Simulasi error di angka 8
    if [ $num -eq 8 ]; then
        echo "❌ Error di angka $num! Stop proses."
        break
    fi
    
    # Proses normal
    echo "✅ Memproses angka $num..."
done
echo ""

# ========================================
# PRAKTIS: Menu dengan Break
# ========================================
echo "📌 BONUS: Menu Loop (Auto Demo)"
echo "─────────────────────────────────────"

pilihan=0
while true
do
    echo "=== MENU ==="
    echo "1. Hitung 1-5"
    echo "2. Tampilkan pesan"
    echo "3. Keluar"
    
    # Auto demo
    ((pilihan++))
    echo "Pilih: $pilihan"
    
    case $pilihan in
        1)
            for x in {1..5}; do echo -n "$x "; done
            echo ""
            ;;
        2)
            echo "Hello dari menu!"
            ;;
        3)
            echo "Keluar... (BREAK!)"
            break
            ;;
    esac
    echo ""
done

echo ""
echo "======================================"
echo "✅ Selesai - BREAK & CONTINUE"
echo "======================================"
