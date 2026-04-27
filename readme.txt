# 📦 Sistem Cek Stok dan Perhitungan Diskon

## 🧾 Deskripsi
Program ini dibuat menggunakan SQL (MySQL) untuk:
- Mengecek status stok produk secara otomatis
- Mengecek status stok berdasarkan input tertentu
- Menghitung total pembayaran setelah diskon

Program menggunakan **database, tabel, dan stored procedure** untuk mengelola dan memproses data.

---

## 🗄️ Struktur Database

### 📌 Nama Database:
`cek_status_stok`

### 📋 Tabel: produk

| Field        | Tipe Data       | Keterangan              |
|-------------|----------------|------------------------|
| id_produk   | INT (PK, AI)   | ID unik produk         |
| nama_produk | VARCHAR(100)   | Nama produk            |
| stok        | INT            | Jumlah stok barang     |

---

## 📊 Contoh Data

| Nama Produk | Stok |
|------------|------|
| Laptop     | 25   |
| Mouse      | 3    |
| Keyboard   | 10   |
| Monitor    | 0    |
| Flashdisk  | 6    |

---

## ⚙️ Stored Procedure

### 1️⃣ cek_stok()
Menampilkan semua produk beserta status stok.

#### Logika:
- Stok = 0 → **Habis**
- Stok 1–5 → **Hampir Habis**
- Stok 6–20 → **Tersedia**
- >20 → **Stok Aman**

#### Contoh:
```sql
CALL cek_stok();