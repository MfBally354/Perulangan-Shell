#!/bin/bash

# ========================================
# PERULANGAN FOR - Shell Script
# File: 01_for.sh
# ========================================

echo "======================================"
echo "      PERULANGAN FOR LOOP             "
echo "======================================"
echo ""

# ========================================
# CARA 1: FOR dengan Range {start..end}
# ========================================
echo "📌 CARA 1: FOR dengan Range"
echo "─────────────────────────────────────"
echo "Menampilkan angka 1-10:"
for i in {1..10}
do
    echo "Angka: $i"
done
echo ""

# ========================================
# CARA 2: FOR dengan List
# ========================================
echo "📌 CARA 2: FOR dengan List"
echo "─────────────────────────────────────"
echo "Iterasi list buah:"
for buah in Apel Jeruk Mangga Pisang Anggur
do
    echo "🍎 Buah: $buah"
done
echo ""

# ========================================
# CARA 3: FOR C-Style
# ========================================
echo "📌 CARA 3: FOR C-Style"
echo "─────────────────────────────────────"
echo "Hitung mundur dari 10 ke 1:"
for ((i=10; i>=1; i--))
do
    echo "Countdown: $i"
done
echo "🚀 Blast off!"
echo ""

# ========================================
# CARA 4: FOR dengan Increment Custom
# ========================================
echo "📌 CARA 4: FOR dengan Step/Increment"
echo "─────────────────────────────────────"
echo "Angka genap 2-20 (step 2):"
for i in {2..20..2}
do
    echo -n "$i "
done
echo ""
echo ""

# ========================================
# CARA 5: FOR dengan Array
# ========================================
echo "📌 CARA 5: FOR dengan Array"
echo "─────────────────────────────────────"
nama_mahasiswa=("Budi" "Ani" "Citra" "Doni" "Eka")
echo "Daftar mahasiswa:"
for ((i=0; i<${#nama_mahasiswa[@]}; i++))
do
    echo "$((i+1)). ${nama_mahasiswa[$i]}"
done
echo ""

# ========================================
# CARA 6: FOR untuk File/Directory
# ========================================
echo "📌 CARA 6: FOR untuk List File"
echo "─────────────────────────────────────"
echo "File .sh di direktori saat ini:"
for file in *.sh
do
    if [ -f "$file" ]; then
        echo "📄 $file"
    fi
done
echo ""

# ========================================
# CONTOH PRAKTIS: Tabel Perkalian
# ========================================
echo "📌 BONUS: Tabel Perkalian 5"
echo "─────────────────────────────────────"
for i in {1..10}
do
    hasil=$((5 * i))
    echo "5 x $i = $hasil"
done
echo ""

echo "======================================"
echo "✅ Selesai - Perulangan FOR"
echo "======================================"
