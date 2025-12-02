# flutter_application_1

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

# LAPORAN TUGAS UTS
## APLIKASI Aestetic_catalog

##  IDENTITAS MAHASISWA

| Data | Keterangan |
|------|------------|
| *Nama* | [Putri leonita cb] |
| *NIM* | [230102108] |
| *Kelas* | [IF23B] |
| *Mata Kuliah* | Pemrograman Perangkat Bergerak |

# DESKRIPSI APLIKASI

Aesthetic Catalog adalah aplikasi katalog produk fashion berbasis Flutter.
Aplikasi ini menampilkan daftar produk berupa foto outfit yang disajikan dalam bentuk card dan grid. Pengguna dapat melihat:

1. Katalog rekomendasi di halaman Home
2. Banner promo
3. Daftar produk dalam bentuk Grid
4. Detail lengkap produk
5. Informasi warna dan ukuran pilihan

# TEKNOLOGI YANG DIGUNAKAN 

| Teknologi       | Versi    | Fungsi                       |
| --------------- | -------- | ---------------------------- |
| Flutter SDK     | 3.x      | Framework utama pembuatan UI |
| Dart            | 3.x      | Bahasa pemrograman           |
| Material Design | Built-in | Komponen UI                  |

# STRUKTUR PROJECT

flutter_application_1/
├── assets/
│   └── images/
│       ├── item1.jpg
│       ├── item2.jpg
│       ├── ... item10.jpg
│       └── promoo.jpg
│
├── lib/
│   ├── main.dart                 # Entry point aplikasi
│   ├── screens/
│   │   ├── home_page.dart        # Halaman utama
│   │   ├── grid_page.dart        # Halaman daftar grid
│   │   └── detail_page.dart      # Halaman detail produk
│   │
│   ├── widgets/
│   │   ├── product_card.dart     # Custom widget card produk
│   │   └── app_header.dart       # Custom header dengan icon
│      
└── pubspec.yaml
# PENJELASAN 
1. screens/: Semua halaman utama
2. widgets/: Menyimpan widget yang dapat digunakan ulang
3. assets/images/: Menyimpan seluruh gambar produk

# IMPLEMENTASI 5 JENIS LAYOUT FLUTTER

1. Layout Dasar (Single Child)
Contoh widget: Container, Padding, SizedBox
implementasi di aplikasi :
Spacing antar elemen (Padding + SizedBox)
Kotak banner promo (Container)
Hero image di DetailPage (Single child)

Container(
  height: 160,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(16),
    image: DecorationImage(
      image: AssetImage("assets/images/promoo.jpg"),
      fit: BoxFit.cover,
    ),
  ),
)

2. Layout Multi-Child (Row/Column)
Dipakai untuk menata elemen secara horizontal dan vertikal.
Implementasi di aplikasi:
Column utama halaman Home
Row di header AppHeader
Column di ProductCard
Column pada DetailPage untuk teks & tombol

Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    AppHeader(title: "Leo Store Catalog"),
    SizedBox(height: 20),
    Text("Rekomendasi Hari Ini"),
  ],
)

3. Layout Kompleks (Stack + Positioned)
Implementasi di aplikasi:
Promo banner dengan tulisan overlay
Hero image di DetailPage dengan nama produk di “posisi absolut”

Stack(
  children: [
    Image.asset(...),
    Positioned(
      bottom: 20,
      left: 20,
      child: Text(title, ...),
    ),
  ],
)

4. Layout Scrollable (ListView, GridView, SingleChildScrollView)
Implementasi utama:

a. ListView Horizontal – HomePage
ListView.builder(
  scrollDirection: Axis.horizontal,

b. GridView – GridPage
GridView.builder(
  crossAxisCount: 2,

c. SingleChildScrollView – DetailPage
SingleChildScrollView(
  child: Column(...),
)

5. Layout Responsif (MediQuerry, Layoutbuilder, atau flexibel)
# Implementasi MediaQuery
MediaQuery diterapkan pada halaman HomePage dan DetailPage untuk membuat UI lebih adaptif pada HP dan Tablet.
# Tujuan Penggunaan MediaQuery
Menentukan apakah layar termasuk HP atau Tablet
Mengubah ukuran teks, padding, dan komponen berdasarkan lebar layar
Menghindari overflow pada layar kecil
Membuat tampilan lebih fleksibel di berbagai device
# Implementasi LayoutBuilder
LayoutBuilder digunakan secara khusus pada GridPage untuk menentukan jumlah kolom GridView berdasarkan ukuran container.
# Tujuan Penggunaan LayoutBuilder
Mengatur jumlah kolom grid secara dinamis
Menyesuaikan layout dengan ukuran layar tanpa hardcode
Meningkatkan fleksibilitas UI dan pengalaman pengguna

# SPESIFIKASI HALAMAN
1. Home Page
✔ Elemen yang ada:
Header custom (AppHeader)
Teks judul “Rekomendasi Hari Ini”
ListView horizontal 10 produk
Banner promo memakai Stack
Tombol navigasi ke GridPage
✔ Layout yang digunakan:
Row + Column
Stack
ListView
Padding / SizedBox

2. Grid Page
✔ Elemen:
AppBar
GridView berisi 10 produk
Tiap item berisi gambar + nama
Navigasi ke DetailPage ketika tap

3. Detail Page
✔ Elemen:
Gambar besar (hero image)
Nama produk
Harga
Deskripsi
Pilihan warna (lingkaran)
Ukuran (S, M, L, XL)
Tombol beli
✔Layout:
Stack + Positioned
SingleChildScrollView
Column

# CUSTOM WIDGET
1. ProductCard (product_card.dart)
Fungsi:
Menampilkan gambar & nama
Digunakan di HomePage & GridPage
Sudah reusable dan bersih
2. AppHeader (app_header.dart)
Fungsi:
Header dengan icon shopping bag
Bisa dipakai ulang di halaman lain

# TEMA APLIKASI
Menggunakan Material 3 default, dengan style:
Warna utama (seedColor): lightBlueAccent
Background: biru pastel
Corner radius membulat (Card & Image)

## | Requirement            | Status Keterangan                            |
| ---------------------- | ------ | -------------------------------------  |
| 5 Jenis Layout Flutter | ✔      | Semua digunakan                       |
| Halaman Home           | ✔      | Header + ListView horizontal + Banner |
| Halaman Grid           | ✔      | GridView minimal 6 item               |
| Halaman Detail         | ✔      | Stack overlay + Scrollable            |
| Custom Widget          | ✔      | ProductCard & AppHeader               |
| Navigasi antar halaman | ✔      | Navigator.push                        |
| Struktur folder sesuai | ✔      | screens/widgets                       |
| Asset image muncul     | ✔      | Sudah benar                           |
| Tidak ada error        | ✔      | Code valid                            |
