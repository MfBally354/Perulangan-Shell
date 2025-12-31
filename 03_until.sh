#!/bin/bash

# ========================================
# PERULANGAN UNTIL - Shell Script
# File: 03_until.sh
# ========================================

echo "======================================"
echo "     PERULANGAN UNTIL LOOP            "
echo "======================================"
echo ""
echo "💡 UNTIL = kebalikan WHILE"
echo "   WHILE: jalankan SELAMA kondisi TRUE"
echo "   UNTIL: jalankan SAMPAI kondisi TRUE"
echo ""

# ========================================
# CARA 1: UNTIL Sederhana
# ========================================
echo "📌 CARA 1: UNTIL Sederhana"
echo "─────────────────────────────────────"
echo "Menampilkan angka 1-10:"
counter=1
until [ $counter -gt 10 ]
do
    echo "Angka: $counter"
    ((counter++))
done
echo ""

# ========================================
# CARA 2: UNTIL dengan Kondisi
# ========================================
echo "📌 CARA 2: UNTIL dengan Kondisi"
echo "─────────────────────────────────────"
echo "Hitung sampai angka genap >= 20:"
num=1
until [ $num -ge 20 ] && [ $((num % 2)) -eq 0 ]
do
    echo "Angka: $num"
    ((num++))
done
echo "✅ Berhenti di: $num"
echo ""

# ========================================
# CARA 3: Countdown dengan UNTIL
# ========================================
echo "📌 CARA 3: Countdown"
echo "─────────────────────────────────────"
echo "Countdown 10 ke 1:"
countdown=10
until [ $countdown -eq 0 ]
do
    echo "⏰ $countdown..."
    ((countdown--))
    sleep 0.2  # delay 0.2 detik
done
echo "🚀 BLAST OFF!"
echo ""

# ========================================
# CARA 4: UNTIL dengan String
# ========================================
echo "📌 CARA 4: UNTIL dengan String"
echo "─────────────────────────────────────"
echo "Loop sampai jawaban = 'selesai':"
jawaban="mulai"
iterasi=0

until [ "$jawaban" == "selesai" ]
do
    ((iterasi++))
    echo "Iterasi ke-$iterasi: jawaban='$jawaban'"
    
    # Simulasi perubahan jawaban
    if [ $iterasi -eq 3 ]; then
        jawaban="selesai"
    else
        jawaban="lanjut"
    fi
done
echo "✅ Loop selesai!"
echo ""

# ========================================
# CARA 5: UNTIL vs WHILE Comparison
# ========================================
echo "📌 CARA 5: Perbandingan UNTIL vs WHILE"
echo "─────────────────────────────────────"

echo "WHILE (selama x <= 5):"
x=1
while [ $x -le 5 ]
do
    echo -n "$x "
    ((x++))
done
echo ""

echo "UNTIL (sampai x > 5):"
x=1
until [ $x -gt 5 ]
do
    echo -n "$x "
    ((x++))
done
echo ""
echo "👉 Hasilnya sama!"
echo ""

# ========================================
# CARA 6: UNTIL dengan File Check
# ========================================
echo "📌 CARA 6: UNTIL untuk File Check"
echo "─────────────────────────────────────"
echo "Simulasi: cek file sampai ditemukan"

file_cek="data_temp.txt"
cek_count=0

# Buat file pada iterasi ke-3 (simulasi)
until [ -f "$file_cek" ]
do
    ((cek_count++))
    echo "Cek ke-$cek_count: file belum ada..."
    
    if [ $cek_count -eq 3 ]; then
        touch "$file_cek"
        echo "✅ File dibuat!"
    fi
    
    sleep 0.3
done

echo "✅ File '$file_cek' ditemukan!"
rm -f "$file_cek"  # hapus file
echo ""

# ========================================
# CONTOH PRAKTIS: Tunggu User Ready
# ========================================
echo "📌 BONUS: Simulasi Tunggu User Ready"
echo "─────────────────────────────────────"

ready="no"
detik=0

echo "Menunggu user ready..."
until [ "$ready" == "yes" ]
do
    ((detik++))
    echo "⏳ Detik ke-$detik..."
    
    # Simulasi user ready setelah 5 detik
    if [ $detik -eq 5 ]; then
        ready="yes"
        echo "✅ User ready!"
    fi
    
    sleep 0.3
done

echo ""
echo "======================================"
echo "✅ Selesai - Perulangan UNTIL"
echo "======================================"
