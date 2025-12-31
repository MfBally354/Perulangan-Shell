# 🔄 Tutorial Perulangan Shell Script

Project pembelajaran tentang **Perulangan (Looping)** di Shell Script Linux.

## 📁 Struktur Project

```
perulangan-shell/
├── README.md                    # Dokumentasi ini
├── 01_for.sh                    # Perulangan FOR
├── 02_while.sh                  # Perulangan WHILE
├── 03_until.sh                  # Perulangan UNTIL
├── 04_break_continue.sh         # BREAK & CONTINUE
└── 05_menu_interaktif.sh        # Menu Interaktif (Bonus)
```

## 🚀 Cara Instalasi

### 1. Buat Folder Project
```bash
mkdir perulangan-shell
cd perulangan-shell
```

### 2. Buat File Satu per Satu dengan Vim

**File 1: FOR Loop**
```bash
vim 01_for.sh
```
- Tekan `i` untuk masuk INSERT mode
- Copy paste kode dari artifact `01_for.sh`
- Tekan `Esc`, ketik `:wq`, Enter

**File 2: WHILE Loop**
```bash
vim 02_while.sh
```
- Ulangi langkah yang sama

**File 3: UNTIL Loop**
```bash
vim 03_until.sh
```

**File 4: BREAK & CONTINUE**
```bash
vim 04_break_continue.sh
```

**File 5: Menu Interaktif**
```bash
vim 05_menu_interaktif.sh
```

**File 6: README**
```bash
vim README.md
```

### 3. Beri Permission Executable
```bash
chmod +x *.sh
```

## ▶️ Cara Menjalankan

### Jalankan Satu per Satu:
```bash
./01_for.sh
./02_while.sh
./03_until.sh
./04_break_continue.sh
```

### Jalankan Menu Interaktif (Rekomendasi):
```bash
./05_menu_interaktif.sh
```

## 📚 Isi Pembelajaran

### 1️⃣ FOR Loop (`01_for.sh`)
- ✅ FOR dengan range `{1..10}`
- ✅ FOR dengan list
- ✅ FOR C-style
- ✅ FOR dengan step/increment
- ✅ FOR dengan array
- ✅ FOR untuk file listing

### 2️⃣ WHILE Loop (`02_while.sh`)
- ✅ WHILE dengan counter
- ✅ WHILE dengan kondisi
- ✅ WHILE multiple conditions
- ✅ WHILE dengan read input
- ✅ Infinite loop dengan break
- ✅ WHILE dengan arithmetic

### 3️⃣ UNTIL Loop (`03_until.sh`)
- ✅ UNTIL sederhana
- ✅ UNTIL dengan kondisi
- ✅ Countdown dengan UNTIL
- ✅ UNTIL dengan string
- ✅ Perbandingan UNTIL vs WHILE
- ✅ UNTIL untuk file check

### 4️⃣ BREAK & CONTINUE (`04_break_continue.sh`)
- ✅ BREAK - keluar dari loop
- ✅ CONTINUE - skip iterasi
- ✅ Kombinasi BREAK & CONTINUE
- ✅ Nested loop dengan BREAK
- ✅ Nested loop dengan CONTINUE
- ✅ Praktik error handling

### 5️⃣ Menu Interaktif (`05_menu_interaktif.sh`)
- ✅ Demo semua jenis loop
- ✅ Kalkulator sederhana
- ✅ Game tebak angka
- ✅ Input validation
- ✅ Menu navigation

## 💡 Tips Vim

| Perintah | Fungsi |
|----------|--------|
| `i` | Masuk mode INSERT (edit) |
| `Esc` | Keluar dari mode INSERT |
| `:w` | Save file |
| `:q` | Quit vim |
| `:wq` | Save dan quit |
| `:q!` | Quit tanpa save |
| `dd` | Hapus 1 baris |
| `yy` | Copy 1 baris |
| `p` | Paste |
| `/kata` | Cari kata |
| `u` | Undo |

## 🎯 Contoh Output

### FOR Loop:
```
Angka: 1
Angka: 2
Angka: 3
...
Angka: 10
```

### WHILE Loop:
```
Counter while: 1
Counter while: 2
...
Counter while: 5
```

### Game Tebak Angka:
```
Percobaan ke-1: Tebak angkanya: 50
📈 Terlalu kecil!

Percobaan ke-2: Tebak angkanya: 75
📉 Terlalu besar!

Percobaan ke-3: Tebak angkanya: 62
🎉 BENAR! Angkanya adalah 62
```

## 🧠 Analogi Sederhana

**Loop seperti:**
- 🔁 **FOR**: "Untuk setiap murid di kelas, panggil namanya"
- ⏰ **WHILE**: "Selama jam pelajaran belum selesai, terus belajar"
- ⏳ **UNTIL**: "Tunggu sampai bel berbunyi, baru istirahat"
- 🛑 **BREAK**: "Stop belajar kalau sudah capek"
- ⏭️ **CONTINUE**: "Skip pelajaran yang sudah paham"

## 📖 Referensi

- [Bash Manual](https://www.gnu.org/software/bash/manual/)
- [Shell Scripting Tutorial](https://www.shellscript.sh/)
- [Vim Cheat Sheet](https://vim.rtorr.com/)

## 🤝 Kontribusi

Silakan modifikasi dan kembangkan sesuai kebutuhan pembelajaran Anda!

## 📝 Lisensi

Free to use untuk pembelajaran.

---

**Selamat Belajar! 🚀**

*Dibuat dengan ❤️ untuk belajar Shell Script*
