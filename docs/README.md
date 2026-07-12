# Sistem Penjadualan Servis Kenderaan Pintar (Haskell)

Sistem ini merupakan sebuah aplikasi pengaturcaraan fungsian tulen (*pure functional programming*) yang dibina menggunakan bahasa **Haskell** dan diuruskan secara deklaratif melalui **Nix Flakes** di NixOS.

Aplikasi ini bertujuan untuk menjana ramalan jadual servis jangka panjang bagi dua kenderaan (**Perodua Bezza 1.3 Auto** dan **Perodua Myvi 1.3 Manual**) serta menyelesaikan masalah pertembungan masa bagi "Servis Mega" (kitaran 80,000 km) secara automatik.


## Ciri-Ciri Utama

* **Logik Fungsian Tulen:** Menggunakan senarai tak terhingga (*infinite streams*) berserta sifat *Lazy Evaluation* untuk simulasi kalendar jangka panjang.
* **Strategi Penapisan Pintar (Pilihan B):** Menganjak garis masa servis Myvi sebanyak +1 bulan bagi mengelakkan komitmen kos Servis Mega berlaku serentak pada bulan yang sama (Januari 2030).
* **Sokongan Pelbagai Antara Muka (Multi-UI):**
  * **CLI:** Paparan teks standard untuk automasi skrip.
  * **TUI:** Antara muka terminal interaktif dipacu oleh pustaka `brick`.
  * **GUI:** Aplikasi desktop grafik asli (*native*) dipacu oleh `gi-gtk`.


## Struktur Direktori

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


## Keperluan Sistem & Pemasangan

Projek ini dikonfigurasikan khas untuk ekosistem NixOS menggunakan Flakes untuk memastikan persekitaran pembangunan yang boleh dibiakkan semula (reproducible).

### 1. Memasuki Persekitaran Pembangunan

Buka terminal di dalam direktori projek dan jalankan:

```Bash
nix develop
```

Arahan ini akan memuat turun GHC, Cabal, serta semua library sistem C (seperti GTK3, Cairo, dan GLib) yang diperlukan oleh GUI.

### 2. Mengompil Projek

Gunakan cabal untuk mengompil kesemua sasaran (targets):

```Bash
cabal build all
```


## Cara Menjalankan Aplikasi

Anda boleh memilih untuk menjalankan aplikasi mengikut mod antara muka yang anda perlukan:

### Mod CLI (Command Line Interface)

Paparan baris demi baris yang ringkas dan pantas:

```Bash
cabal run servis-cli
```

### Mod TUI (Text User Interface)

Paparan interaktif di dalam terminal. Gunakan papan kekunci untuk menukar paparan kenderaan:

```
  - Tekan B untuk Bezza

  - Tekan M untuk Myvi

  - Tekan Q untuk keluar
```

```Bash
cabal run servis-tui
```

### Mod GUI (Graphical User Interface)

Paparan tetingkap desktop grafik asli Linux (GTK):

```Bash
cabal run servis-gui
```


## Logik Perniagaan & Kitaran Servis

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

Dengan anjakan ini, aliran tunai dan pengurusan masa anda terselamat daripada pertembungan dua Servis Mega serentak!


Dibangunkan dengan penuh minat terhadap Haskell & NixOS oleh Najib.

