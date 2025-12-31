#!/bin/bash

# ========================================
# MENU INTERAKTIF - Shell Script
# File: 05_menu_interaktif.sh
# Kombinasi semua jenis loop
# ========================================

# Fungsi untuk clear screen (opsional)
clear_screen() {
    clear 2>/dev/null || echo ""
}

# Fungsi banner
show_banner() {
    echo "======================================"
    echo "   🎯 MENU INTERAKTIF PERULANGAN     "
    echo "======================================"
    echo ""
}

# ========================================
# MAIN MENU
# ========================================
main_menu() {
    while true
    do
        show_banner
        echo "Pilih jenis perulangan:"
        echo "1. Demo FOR Loop"
        echo "2. Demo WHILE Loop"
        echo "3. Demo UNTIL Loop"
        echo "4. Demo BREAK & CONTINUE"
        echo "5. Kalkulator Sederhana (Loop)"
        echo "6. Game Tebak Angka"
        echo "0. Keluar"
        echo ""
        echo -n "Pilihan Anda [0-6]: "
        read pilihan
        
        case $pilihan in
            1) demo_for ;;
            2) demo_while ;;
            3) demo_until ;;
            4) demo_break_continue ;;
            5) kalkulator ;;
            6) game_tebak_angka ;;
            0) 
                echo ""
                echo "👋 Terima kasih! Sampai jumpa!"
                exit 0
                ;;
            *)
                echo "❌ Pilihan tidak valid!"
                sleep 2
                ;;
        esac
    done
}

# ========================================
# DEMO FOR LOOP
# ========================================
demo_for() {
    clear_screen
    echo "======================================"
    echo "   DEMO FOR LOOP                      "
    echo "======================================"
    echo ""
    
    echo "Masukkan batas angka (contoh: 10): "
    read batas
    
    # Validasi input
    if ! [[ "$batas" =~ ^[0-9]+$ ]]; then
        echo "❌ Input harus angka!"
        sleep 2
        return
    fi
    
    echo ""
    echo "Menampilkan angka 1 sampai $batas:"
    for ((i=1; i<=batas; i++))
    do
        echo -n "$i "
    done
    echo ""
    echo ""
    
    echo "Tekan ENTER untuk kembali ke menu..."
    read
}

# ========================================
# DEMO WHILE LOOP
# ========================================
demo_while() {
    clear_screen
    echo "======================================"
    echo "   DEMO WHILE LOOP                    "
    echo "======================================"
    echo ""
    
    echo "Hitung mundur dari berapa? (contoh: 10): "
    read start
    
    if ! [[ "$start" =~ ^[0-9]+$ ]]; then
        echo "❌ Input harus angka!"
        sleep 2
        return
    fi
    
    echo ""
    echo "Countdown:"
    counter=$start
    while [ $counter -gt 0 ]
    do
        echo "⏰ $counter..."
        ((counter--))
        sleep 0.5
    done
    echo "🚀 SELESAI!"
    echo ""
    
    echo "Tekan ENTER untuk kembali ke menu..."
    read
}

# ========================================
# DEMO UNTIL LOOP
# ========================================
demo_until() {
    clear_screen
    echo "======================================"
    echo "   DEMO UNTIL LOOP                    "
    echo "======================================"
    echo ""
    
    echo "Hitung naik sampai angka berapa? (contoh: 10): "
    read target
    
    if ! [[ "$target" =~ ^[0-9]+$ ]]; then
        echo "❌ Input harus angka!"
        sleep 2
        return
    fi
    
    echo ""
    echo "Menghitung sampai $target:"
    num=1
    until [ $num -gt $target ]
    do
        echo -n "$num "
        ((num++))
    done
    echo ""
    echo "✅ Selesai!"
    echo ""
    
    echo "Tekan ENTER untuk kembali ke menu..."
    read
}

# ========================================
# DEMO BREAK & CONTINUE
# ========================================
demo_break_continue() {
    clear_screen
    echo "======================================"
    echo "   DEMO BREAK & CONTINUE              "
    echo "======================================"
    echo ""
    
    echo "Menampilkan angka 1-20:"
    echo "- Skip angka genap (CONTINUE)"
    echo "- Berhenti di angka 15 (BREAK)"
    echo ""
    
    for i in {1..20}
    do
        # Skip angka genap
        if [ $((i % 2)) -eq 0 ]; then
            continue
        fi
        
        # Break jika > 15
        if [ $i -gt 15 ]; then
            echo ""
            echo "❌ BREAK di angka $i!"
            break
        fi
        
        echo -n "$i "
    done
    
    echo ""
    echo ""
    echo "Tekan ENTER untuk kembali ke menu..."
    read
}

# ========================================
# KALKULATOR SEDERHANA
# ========================================
kalkulator() {
    while true
    do
        clear_screen
        echo "======================================"
        echo "   KALKULATOR SEDERHANA               "
        echo "======================================"
        echo ""
        echo "1. Tambah (+)"
        echo "2. Kurang (-)"
        echo "3. Kali (×)"
        echo "4. Bagi (÷)"
        echo "0. Kembali"
        echo ""
        echo -n "Pilih operasi: "
        read operasi
        
        if [ "$operasi" == "0" ]; then
            break
        fi
        
        echo -n "Masukkan angka pertama: "
        read angka1
        echo -n "Masukkan angka kedua: "
        read angka2
        
        # Validasi input
        if ! [[ "$angka1" =~ ^-?[0-9]+$ ]] || ! [[ "$angka2" =~ ^-?[0-9]+$ ]]; then
            echo "❌ Input harus angka!"
            sleep 2
            continue
        fi
        
        echo ""
        case $operasi in
            1) 
                hasil=$((angka1 + angka2))
                echo "✅ $angka1 + $angka2 = $hasil"
                ;;
            2) 
                hasil=$((angka1 - angka2))
                echo "✅ $angka1 - $angka2 = $hasil"
                ;;
            3) 
                hasil=$((angka1 * angka2))
                echo "✅ $angka1 × $angka2 = $hasil"
                ;;
            4) 
                if [ $angka2 -eq 0 ]; then
                    echo "❌ Tidak bisa dibagi dengan 0!"
                else
                    hasil=$((angka1 / angka2))
                    echo "✅ $angka1 ÷ $angka2 = $hasil"
                fi
                ;;
            *)
                echo "❌ Operasi tidak valid!"
                ;;
        esac
        
        echo ""
        echo "Tekan ENTER untuk lanjut..."
        read
    done
}

# ========================================
# GAME TEBAK ANGKA
# ========================================
game_tebak_angka() {
    clear_screen
    echo "======================================"
    echo "   🎮 GAME TEBAK ANGKA                "
    echo "======================================"
    echo ""
    
    # Generate random number 1-100
    target=$((RANDOM % 100 + 1))
    percobaan=0
    max_percobaan=7
    
    echo "Saya menyimpan angka antara 1-100"
    echo "Anda punya $max_percobaan kali percobaan"
    echo ""
    
    while [ $percobaan -lt $max_percobaan ]
    do
        ((percobaan++))
        echo -n "Percobaan ke-$percobaan: Tebak angkanya: "
        read tebakan
        
        # Validasi input
        if ! [[ "$tebakan" =~ ^[0-9]+$ ]]; then
            echo "❌ Harus angka!"
            ((percobaan--))
            continue
        fi
        
        if [ $tebakan -eq $target ]; then
            echo ""
            echo "🎉 BENAR! Angkanya adalah $target"
            echo "✅ Anda berhasil dalam $percobaan percobaan!"
            break
        elif [ $tebakan -lt $target ]; then
            echo "📈 Terlalu kecil!"
        else
            echo "📉 Terlalu besar!"
        fi
        
        sisa=$((max_percobaan - percobaan))
        if [ $sisa -gt 0 ]; then
            echo "   Sisa $sisa percobaan"
        fi
        echo ""
    done
    
    if [ $percobaan -eq $max_percobaan ] && [ $tebakan -ne $target ]; then
        echo ""
        echo "😢 Game Over! Angka yang benar adalah $target"
    fi
    
    echo ""
    echo "Tekan ENTER untuk kembali ke menu..."
    read
}

# ========================================
# JALANKAN PROGRAM
# ========================================
clear_screen
main_menu
