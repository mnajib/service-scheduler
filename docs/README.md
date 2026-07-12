# Sistem Penjadualan Servis Kenderaan Pintar (Haskell)

Sistem ini merupakan sebuah aplikasi pengaturcaraan fungsian tulen (*pure functional programming*) yang dibina menggunakan bahasa **Haskell** dan diuruskan secara deklaratif melalui **Nix Flakes** di NixOS.

Aplikasi ini bertujuan untuk menjana ramalan jadual servis jangka panjang bagi dua kenderaan (**Perodua Bezza 1.3 Auto** dan **Perodua Myvi 1.3 Manual**) serta menyelesaikan masalah pertembungan masa bagi "Servis Mega" (kitaran 80,000 km) secara automatik.

Berikut adalah contoh salah satu output:

```Term
[2026-07-12 22:19:42] [najib@nyxora:~/src/service-scheduler]$ cabal run servis-cli
=========================================================
   SISTEM PENJADUALAN SERVIS PINTAR (MOD CLI TRADISIONAL)
=========================================================

>>> JADUAL RAMALAN SERVIS: PERODUA BEZZA 1.3 AUTO
  Tarikh      |  Perbatuan  |  Komponen Yang Perlu Ditukar
  -------------------------------------------------------
  2027-01-05  |  20000 KM  -->  [MinyakEnjin,AirFilter,CabinFilter]
  2027-07-05  |  30000 KM  -->  [MinyakEnjin]
  2028-01-05  |  40000 KM  -->  [MinyakEnjin,AirFilter,CabinFilter,MinyakGearbox,MinyakBrek]
  2028-07-05  |  50000 KM  -->  [MinyakEnjin]
  2029-01-05  |  60000 KM  -->  [MinyakEnjin,AirFilter,CabinFilter]
  2029-07-05  |  70000 KM  -->  [MinyakEnjin]
  2030-01-05  |  80000 KM  -->  [MinyakEnjin,AirFilter,CabinFilter,MinyakGearbox,MinyakBrek,PenapisGearbox,Coolant,SparkPlug]

---------------------------------------------------------

>>> JADUAL RAMALAN SERVIS: PERODUA MYVI 1.3 MANUAL (DIANJAK +1 BULAN)
  Tarikh      |  Perbatuan  |  Komponen Yang Perlu Ditukar
  -------------------------------------------------------
  2027-02-04  |  20000 KM  -->  [MinyakEnjin,AirFilter]
  2027-08-04  |  30000 KM  -->  [MinyakEnjin]
  2028-02-04  |  40000 KM  -->  [MinyakEnjin,AirFilter,MinyakGearbox,MinyakBrek,PowerSteeringFluid,SparkPlug,Coolant]
  2028-08-04  |  50000 KM  -->  [MinyakEnjin]
  2029-02-04  |  60000 KM  -->  [MinyakEnjin,AirFilter]
  2029-08-04  |  70000 KM  -->  [MinyakEnjin]
  2030-02-04  |  80000 KM  -->  [MinyakEnjin,AirFilter,MinyakGearbox,MinyakBrek,PowerSteeringFluid,SparkPlug,Coolant,FuelFilter]

=========================================================
 Nota: Jadual di atas dioptimumkan pada kitaran 80,000 KM.
       Sila patuhi penanda Bulan/Tahun jika perbatuan rendah.
=========================================================
[2026-07-12 22:19:51] [najib@nyxora:~/src/service-scheduler]$
```

## 1. Ciri-Ciri Utama

* **Logik Fungsian Tulen:** Menggunakan senarai tak terhingga (*infinite streams*) berserta sifat *Lazy Evaluation* untuk simulasi kalendar jangka panjang.
* **Strategi Penapisan Pintar (Pilihan B):** Menganjak garis masa servis Myvi sebanyak +1 bulan bagi mengelakkan komitmen kos Servis Mega berlaku serentak pada bulan yang sama (Januari 2030).
* **Sokongan Pelbagai Antara Muka (Multi-UI):**
  * **CLI:** Paparan teks standard untuk automasi skrip.
  * **TUI:** Antara muka terminal interaktif dipacu oleh pustaka `brick`.
  * **GUI:** Aplikasi desktop grafik asli (*native*) dipacu oleh `gi-gtk`.


## 2. Struktur Direktori

Projek ini disusun mengikut prinsip *Separation of Concerns* (Pemisahan Kebimbangan):

```text
.
├── flake.nix                  # Konfigurasi persekitaran NixOS (GHC & GTK system libs)
├── servis-scheduler.cabal     # Metadata projek dan pengurusan dependensi Haskell
├── src/
│   └── Jadual.hs              # Logik teras (Pure engine: pengiraan kalendar & komponen)
└── app/
    ├── cli/
    │   └── MainCli.hs         # Aplikasi paparan mod CLI biasa
    ├── tui/
    │   └── MainTui.hs         # Aplikasi paparan mod Terminal Interaktif (Brick)
    └── gui/
        └── MainGui.hs         # Aplikasi paparan mod Desktop Window (GTK)
```


## 3. Keperluan Sistem & Pemasangan

Projek ini dikonfigurasikan khas untuk ekosistem NixOS menggunakan Flakes untuk memastikan persekitaran pembangunan yang boleh dibiakkan semula (reproducible).

### 3.1. Memasuki Persekitaran Pembangunan

Buka terminal di dalam direktori projek dan jalankan:

```Bash
nix develop
```

Arahan ini akan memuat turun GHC, Cabal, serta semua library sistem C (seperti GTK3, Cairo, dan GLib) yang diperlukan oleh GUI.

### 3.2. Mengompil Projek

Gunakan cabal untuk mengompil kesemua sasaran (targets):

```Bash
cabal build all
```


## 4. Cara Menjalankan Aplikasi

Anda boleh memilih untuk menjalankan aplikasi mengikut mod antara muka yang anda perlukan:

### 4.1. Mod CLI (Command Line Interface)

Paparan baris demi baris yang ringkas dan pantas:

```Bash
cabal run servis-cli
```

### 4.2. Mod TUI (Text User Interface)

Paparan interaktif di dalam terminal. Gunakan papan kekunci untuk menukar paparan kenderaan:

```
  - Tekan B untuk Bezza

  - Tekan M untuk Myvi

  - Tekan Q untuk keluar
```

```Bash
cabal run servis-tui
```

### 4.3. Mod GUI (Graphical User Interface)

Paparan tetingkap desktop grafik asli Linux (GTK):

```Bash
cabal run servis-gui
```


## 5. Logik Perniagaan & Kitaran Servis

Sistem ini menggunakan nisbah perbatuan yang dioptimumkan berdasarkan rekod servis terakhir pada Julai 2026 (Kitaran Asas 10,000 km telah selesai):

```
    Perodua Bezza 1.3 Auto

        Tarikh Kitaran Asas: 2026-07-05

        Unjuran Servis Mega (80k): 2030-01-05

    Perodua Myvi 1.3 Manual (Dianjak)

        Tarikh Kitaran Asas: 2026-07-04

        Pilihan B (Anjakan +1 Bulan): Kitaran seterusnya bermula pada Februari 2027 (berbanding Januari 2027 asal).

        Unjuran Servis Mega (80k): 2030-02-04
```

Dengan anjakan ini, 'aliran tunai' dan 'pengurusan masa' terselamat daripada pertembungan dua Servis Mega serentak!


*Dibangunkan dengan penuh minat terhadap Haskell & NixOS oleh Najib :D

