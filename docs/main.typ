#set document(title: "Laporan Praktikum E06 - Client-Side Rendering")
#set page(
  numbering: "1",
  number-align: center,
  margin: (left: 3cm, right: 3cm, top: 3cm, bottom: 3cm)
)
#set text(font: "New Computer Modern", size: 12pt)
#set par(justify: true, leading: 0.65em)

#align(center)[
  #text(size: 18pt, weight: "bold")[
    LAPORAN PRAKTIKUM\
    PEMROGRAMAN BERBASIS KERANGKA KERJA
  ]
  
  #v(1em)
  
  #text(size: 16pt, weight: "bold")[
    E06 - CLIENT-SIDE RENDERING (CSR)
  ]
  
  #v(1em)
  
  #text(size: 14pt)[
    Posts Management System\
    dengan NestJS dan Next.js/React
  ]
  
  #v(3em)
  
  #text(size: 12pt)[
    Disusun Oleh:\
    Fairuz Fuadi\
    5025221315
  ]
  
  #v(1em)
  
  #text(size: 12pt)[
    #datetime.today().display("[day] [month repr:long] [year]")
  ]
  
  #v(2em)
  
  #text(size: 12pt)[
    PROGRAM STUDI TEKNIK INFORMATIKA\
    INSTITUT TEKNOLOGI SEPULUH NOPEMBER\
    SURABAYA\
    #datetime.today().year()
  ]
]

#pagebreak()

#outline(
  title: "DAFTAR ISI",
  indent: auto
)

#pagebreak()

= PENDAHULUAN

== Latar Belakang

Perkembangan teknologi web modern menuntut aplikasi yang responsif dan interaktif. Client-Side Rendering (CSR) merupakan pendekatan yang memisahkan logika frontend dan backend, memungkinkan pengembangan aplikasi web yang lebih dinamis dan scalable. Praktikum ini mengimplementasikan sistem manajemen posts menggunakan arsitektur CSR dengan NestJS sebagai backend dan Next.js/React sebagai frontend.

== Tujuan

Tujuan dari praktikum ini adalah:

1. Memahami konsep Client-Side Rendering dalam pengembangan aplikasi web
2. Mengimplementasikan REST API menggunakan NestJS dengan Prisma ORM
3. Membangun frontend interaktif menggunakan React dan Next.js
4. Membandingkan pendekatan Template Engine dengan Client-Side Rendering
5. Melakukan integrasi frontend-backend melalui HTTP REST API

== Ruang Lingkup

Praktikum ini mencakup:
- Implementasi CRUD (Create, Read, Update, Delete) operations
- Sistem posts dengan fitur nested replies
- Integrasi database menggunakan Prisma ORM dengan SQLite
- Konfigurasi CORS untuk komunikasi cross-origin
- State management menggunakan React Hooks
- Error handling dan loading states

#pagebreak()

= LANDASAN TEORI

== Client-Side Rendering (CSR)

Client-Side Rendering adalah pendekatan pengembangan web di mana rendering halaman dilakukan di browser pengguna menggunakan JavaScript. Server hanya mengirimkan HTML minimal dan data dalam format JSON, sementara browser yang bertanggung jawab merender tampilan akhir.

== NestJS

NestJS adalah framework Node.js yang menggunakan TypeScript untuk membangun aplikasi server-side yang efisien dan scalable. Framework ini terinspirasi dari Angular dan menggunakan konsep modular dengan dependency injection.

== Next.js dan React

Next.js adalah framework React yang menyediakan fitur-fitur seperti Server-Side Rendering (SSR), Static Site Generation (SSG), dan routing otomatis. React sendiri adalah library JavaScript untuk membangun user interface berbasis komponen.

== Prisma ORM

Prisma adalah Object-Relational Mapping (ORM) modern yang menyediakan type-safe database access untuk Node.js dan TypeScript. Prisma memudahkan interaksi dengan database melalui schema yang deklaratif.

#pagebreak()

= IMPLEMENTASI

== Perubahan dari Program Awal

Praktikum ini dimulai dengan kode template yang memiliki data hardcoded. Berikut adalah perubahan yang dilakukan:

=== Backend Implementation

==== 1. Posts Service

File: `backend/src/posts/posts.service.ts`

Implementasi yang dilakukan:
- Injeksi `PrismaService` untuk koneksi database
- Method `findAll()`: Mengambil semua posts dengan nested replies
- Method `findOne(id)`: Mengambil satu post berdasarkan ID
- Method `create(dto)`: Membuat post atau reply baru
- Method `update(id, dto)`: Mengupdate konten post
- Method `remove(id)`: Menghapus post dengan cascade delete
- Method `findReplies(id)`: Mengambil semua replies dari post tertentu

==== 2. Posts Controller

File: `backend/src/posts/posts.controller.ts`

Implementasi REST API endpoints:
- `GET /posts` - Mengambil semua posts
- `POST /posts` - Membuat post atau reply baru
- `GET /posts/:id` - Mengambil post spesifik
- `PUT /posts/:id` - Mengupdate post
- `DELETE /posts/:id` - Menghapus post
- `GET /posts/:id/replies` - Mengambil replies dari post

==== 3. CORS Configuration

File: `backend/src/main.ts`

Menambahkan konfigurasi CORS untuk mengizinkan request dari frontend di localhost:3001 dan localhost:3002.

=== Frontend Implementation

==== 1. Homepage

File: `frontend/pages/index.tsx`

Perubahan:
- Mengganti array hardcoded dengan fetch ke API `GET /posts`
- Implementasi async/await dengan try-catch untuk error handling
- Update `handleDelete()` untuk memanggil `DELETE /posts/:id`

==== 2. Post Details Page

File: `frontend/pages/posts/[id].tsx`

Perubahan:
- Mengganti pencarian data hardcoded dengan fetch ke API `GET /posts/:id`
- Dynamic loading untuk parent post jika ada `replyToId`
- Integrasi delete functionality dengan backend API

==== 3. New Post Page

File: `frontend/pages/posts/new.tsx`

Perubahan:
- Mengganti simulasi `setTimeout()` dengan real HTTP POST request
- Pengiriman data sebagai JSON ke endpoint `/posts`
- Redirect otomatis ke homepage setelah berhasil create

#pagebreak()

= SETUP DAN INSTALASI

== Prerequisites

Software yang dibutuhkan:
- Node.js versi 18 atau lebih baru
- pnpm (package manager)
- Git untuk version control
- Browser modern (Chrome, Firefox, Edge)

== Langkah Instalasi

=== Backend Setup

```bash
# Masuk ke direktori backend
cd backend

# Install dependencies
pnpm install

# Generate Prisma Client
npx prisma generate

# Buat database
npx prisma db push
```

=== Frontend Setup

```bash
# Masuk ke direktori frontend
cd frontend

# Install dependencies
pnpm install
```

== Menjalankan Aplikasi

Aplikasi memerlukan 2 terminal yang berjalan bersamaan:

=== Terminal 1: Backend Server

```bash
cd backend
npm run start:dev
```

Output yang diharapkan:
```
[Nest] LOG [NestFactory] Starting Nest application...
🚀 NestJS Posts API is running on http://localhost:3000
```

=== Terminal 2: Frontend Server

```bash
cd frontend
npm run dev
```

Output yang diharapkan:
```
▲ Next.js 15.5.4
- Local: http://localhost:3001
```

== Akses Aplikasi

- Frontend: http://localhost:3001
- Backend API: http://localhost:3000/posts

#pagebreak()

= HASIL DAN PEMBAHASAN

== Tampilan Aplikasi

=== Halaman Utama (Homepage)

#align(center)[
  #image("images/gambar1.png", width: 90%)
  
  _Gambar 1. Halaman utama menampilkan daftar posts_
]

Pada Gambar 1, terlihat halaman utama aplikasi yang menampilkan daftar posts. Setiap post card menampilkan nama poster, konten, dan waktu posting. Terdapat button untuk View, Reply, Edit, dan Delete. Jika post memiliki replies, akan ditampilkan di bawah post utama dengan indentasi.

=== Form Create New Post

#align(center)[
  #image("images/gambar2.png", width: 90%)
  
  _Gambar 2. Form untuk membuat post baru_
]

Gambar 2 menunjukkan form untuk membuat post baru. Form terdiri dari dua input: nama poster dan konten post. Button "Create Post" akan disabled saat proses pengiriman data ke backend.

=== Halaman Detail Post

#align(center)[
  #image("images/gambar3.png", width: 90%)
  
  _Gambar 3. Halaman detail menampilkan informasi lengkap post_
]

Halaman detail pada Gambar 3 menampilkan informasi lengkap dari sebuah post, termasuk metadata seperti ID, waktu dibuat, dan waktu diupdate. Jika post merupakan reply, akan ditampilkan parent post di bagian atas.

#pagebreak()

=== Form Edit Post

#align(center)[
  #image("images/gambar4.png", width: 90%)
  
  _Gambar 4. Form untuk mengedit post yang sudah ada_
]

Form edit pada Gambar 4 memuat konten post yang akan diubah. Informasi read-only seperti nama poster dan waktu posting ditampilkan di bawah form.

=== Form Reply to Post

#align(center)[
  #image("images/gambar5.png", width: 90%)
  
  _Gambar 5. Form untuk membuat reply pada post_
]

Gambar 5 menampilkan form reply dengan preview post yang akan di-reply di bagian atas. Form ini memungkinkan nested conversation dalam sistem posts.

=== Loading State

#align(center)[
  #image("images/gambar6.png", width: 90%)
  
  _Gambar 6. Indikator loading saat mengambil data dari API_
]

Spinner loading pada Gambar 6 muncul saat aplikasi sedang mengambil data dari backend API.

=== Error State

#align(center)[
  #image("images/gambar7.png", width: 90%)
  
  _Gambar 7. Tampilan error message saat terjadi kesalahan_
]

Alert error pada Gambar 7 muncul ketika terjadi kegagalan dalam fetch data atau komunikasi dengan backend.

#pagebreak()

== Analisis Perbandingan

=== Template Engine (Server-Side Rendering)

Template engine seperti EJS bekerja dengan cara merender HTML di sisi server. Data dimasukkan ke dalam template, kemudian hasilnya dikirim sebagai HTML lengkap ke browser.

*Kelebihan:*
- SEO lebih baik karena konten sudah dalam bentuk HTML
- Loading awal lebih cepat
- Tidak memerlukan JavaScript yang kompleks di client
- Deployment lebih sederhana

*Kekurangan:*
- Setiap perubahan data memerlukan refresh halaman
- Beban server lebih tinggi
- Interaktivitas terbatas
- Frontend dan backend terikat dalam satu codebase

=== Client-Side Rendering (React/Next.js)

React merender konten di browser menggunakan JavaScript. Server hanya mengirim HTML minimal dan data JSON.

*Kelebihan:*
- Interaktivitas maksimal tanpa reload halaman
- Pemisahan clear antara frontend dan backend
- Server lebih ringan (hanya serve JSON)
- Komponen reusable dan state management yang efisien

*Kekurangan:*
- Loading awal lebih lambat
- SEO memerlukan konfigurasi tambahan (SSR/SSG)
- Kompleksitas lebih tinggi
- Memerlukan browser modern

=== Pilihan Teknologi untuk Proyek Ini

Untuk sistem posts management ini, CSR dengan React terbukti lebih sesuai karena:

1. *User Experience*: Pengguna dapat melakukan CRUD operations tanpa reload halaman, menciptakan pengalaman yang lebih smooth

2. *Arsitektur*: Pemisahan frontend-backend memudahkan scaling dan development paralel

3. *Maintainability*: Kode lebih modular dengan komponen React yang reusable

4. *Flexibility*: API dapat digunakan oleh berbagai client (web, mobile, dll)

Template engine lebih cocok untuk website statis seperti blog atau dokumentasi yang tidak memerlukan interaktivitas tinggi.

#pagebreak()

== Testing dan Validasi

=== Backend API Testing

Semua endpoint telah diuji menggunakan PowerShell `Invoke-RestMethod`:

#table(
  columns: (auto, auto, auto),
  [*Method*], [*Endpoint*], [*Status*],
  [`GET`], [`/posts`], [✓ Berhasil],
  [`POST`], [`/posts`], [✓ Berhasil],
  [`GET`], [`/posts/:id`], [✓ Berhasil],
  [`PUT`], [`/posts/:id`], [✓ Berhasil],
  [`DELETE`], [`/posts/:id`], [✓ Berhasil],
  [`GET`], [`/posts/:id/replies`], [✓ Berhasil],
)

Hasil testing menunjukkan:
- Semua CRUD operations berfungsi dengan baik
- Nested replies dapat dibuat dan diambil
- Cascade delete berfungsi (menghapus parent akan menghapus replies)
- Error handling berjalan sesuai spesifikasi

=== Frontend Integration Testing

Testing integrasi frontend-backend:
- ✓ Homepage berhasil fetch dan display posts dari API
- ✓ Create post mengirim data dan redirect ke homepage
- ✓ Edit post mengupdate data melalui API
- ✓ Delete post menghapus data dari database
- ✓ Reply functionality menciptakan nested posts
- ✓ Loading states dan error handling berfungsi
- ✓ CORS configuration memungkinkan cross-origin requests

#pagebreak()

= KESIMPULAN DAN SARAN

== Kesimpulan

Berdasarkan implementasi dan testing yang telah dilakukan, dapat disimpulkan:

1. Client-Side Rendering dengan React/Next.js cocok untuk aplikasi yang memerlukan interaktivitas tinggi seperti sistem posts management

2. Pemisahan frontend dan backend melalui REST API menciptakan arsitektur yang lebih modular dan mudah di-maintain

3. React Hooks (`useState`, `useEffect`) menyederhanakan state management dibanding class components

4. Prisma ORM mempermudah interaksi dengan database dengan type-safety yang baik

5. CORS configuration penting untuk komunikasi frontend-backend pada port yang berbeda

6. Semua fitur CRUD, nested replies, dan error handling berhasil diimplementasikan dan berfungsi dengan baik

== Saran

Beberapa saran untuk pengembangan lebih lanjut:

1. Implementasi authentication dan authorization untuk keamanan
2. Menambahkan pagination untuk performa saat data banyak
3. Implementasi real-time updates menggunakan WebSocket
4. Menambahkan fitur search dan filter posts
5. Implementasi unit testing dan integration testing
6. Deploy aplikasi ke production environment (Vercel untuk frontend, Railway/Heroku untuk backend)
7. Optimasi SEO dengan menggunakan Next.js SSR/SSG

#pagebreak()

= DAFTAR PUSTAKA

+ NestJS Documentation. (2024). _Introduction_. https://nestjs.com
+ Next.js Documentation. (2024). _Getting Started_. https://nextjs.org
+ React Documentation. (2024). _Quick Start_. https://react.dev
+ Prisma Documentation. (2024). _Getting Started_. https://www.prisma.io
+ MDN Web Docs. (2024). _HTTP CORS_. https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS

= Perubahan dari Program Sebelumnya

Proyek ini mengimplementasikan sistem manajemen posts dengan arsitektur Client-Side Rendering. Berikut adalah perubahan yang dilakukan:

== Backend (NestJS)

=== 1. Posts Service (`backend/src/posts/posts.service.ts`)

*TODO yang diimplementasikan:*
- Injeksi `PrismaService` untuk akses database
- `findAll()`: Mengambil semua posts dengan nested replies dari database
- `findOne(id)`: Mengambil satu post berdasarkan ID dengan semua replies
- `create(dto)`: Membuat post atau reply baru di database
- `update(id, dto)`: Mengupdate konten post berdasarkan ID
- `remove(id)`: Menghapus post dan semua replies-nya (cascade delete)
- `findReplies(id)`: Mengambil semua replies dari post tertentu

=== 2. Posts Controller (`backend/src/posts/posts.controller.ts`)

*TODO yang diimplementasikan:*
- Injeksi `PostsService` untuk business logic
- `GET /posts`: Endpoint untuk mengambil semua posts
- `POST /posts`: Endpoint untuk membuat post/reply baru
- `GET /posts/:id`: Endpoint untuk mengambil post spesifik
- `PUT /posts/:id`: Endpoint untuk mengupdate post
- `DELETE /posts/:id`: Endpoint untuk menghapus post
- `GET /posts/:id/replies`: Endpoint untuk mengambil replies post

=== 3. CORS Configuration (`backend/src/main.ts`)

*Penambahan:*
- Konfigurasi CORS untuk mengizinkan request dari frontend (localhost:3001)
- Methods: GET, POST, PUT, DELETE
- Origin: http://localhost:3001, http://localhost:3002

== Frontend (Next.js/React)

=== 1. Home Page (`frontend/pages/index.tsx`)

*Perubahan:*
- Mengganti array hardcoded dengan API call: `fetch("http://localhost:3000/posts")`
- Implementasi async/await dengan error handling
- Delete button sekarang memanggil API DELETE

=== 2. Post Details Page (`frontend/pages/posts/[id].tsx`)

*Perubahan:*
- Mengganti hardcoded post lookup dengan API fetch ke `/posts/:id`
- Dynamic loading parent post jika post adalah reply
- Delete functionality terintegrasi dengan backend API

=== 3. New Post Page (`frontend/pages/posts/new.tsx`)

*Perubahan:*
- Mengganti `setTimeout()` simulasi dengan real POST request
- Mengirim data form sebagai JSON ke backend
- Redirect ke homepage setelah sukses create

#pagebreak()

= Setup dan Instalasi

== Prerequisites

Pastikan sudah terinstall:
- Node.js (v18 atau lebih baru)
- pnpm (package manager)
- Git

== Instalasi Dependencies

=== Backend Setup

```bash
# Masuk ke folder backend
cd backend

# Install dependencies
pnpm install

# Generate Prisma Client
npx prisma generate

# Create database
npx prisma db push
```

=== Frontend Setup

```bash
# Masuk ke folder frontend
cd frontend

# Install dependencies
pnpm install
```

= Cara Menjalankan Aplikasi

Aplikasi ini memerlukan *3 terminal* yang berjalan bersamaan:

== Terminal 1: Backend Server

```bash
cd backend
npm run start:dev
```

*Output yang diharapkan:*
```
[Nest] LOG [NestFactory] Starting Nest application...
[Nest] LOG [RouterExplorer] Mapped {/posts, GET} route
[Nest] LOG [RouterExplorer] Mapped {/posts, POST} route
[Nest] LOG [RouterExplorer] Mapped {/posts/:id, GET} route
[Nest] LOG [RouterExplorer] Mapped {/posts/:id, PUT} route
[Nest] LOG [RouterExplorer] Mapped {/posts/:id, DELETE} route
🚀 NestJS Posts API is running on http://localhost:3000
```

*Jangan tutup terminal ini!* Backend harus tetap berjalan.

== Terminal 2: Frontend Server

```bash
cd frontend
npm run dev
```

*Output yang diharapkan:*
```
▲ Next.js 15.5.4
- Local:        http://localhost:3001
```

*Jangan tutup terminal ini!* Frontend harus tetap berjalan.

== Terminal 3: Testing (Opsional)

Terminal ini untuk testing API menggunakan PowerShell:

```powershell
# Test GET all posts
Invoke-RestMethod -Uri "http://localhost:3000/posts" -Method Get

# Test CREATE post
$body = @{posterName="Test User"; content="Test post"} | ConvertTo-Json
Invoke-RestMethod -Uri "http://localhost:3000/posts" -Method Post -Body $body -ContentType "application/json"
```

== Akses Aplikasi

Setelah kedua server berjalan, buka browser dan akses:

*Frontend:* http://localhost:3001

*Backend API:* http://localhost:3000/posts

#pagebreak()

= Tampilan Aplikasi Web

== Halaman 1: Homepage - Daftar Posts

#align(center)[
  #image("images/gambar1.png", width: 100%)
  
  _Gambar 1. Homepage dengan daftar posts_
]

*Deskripsi:*
- Menampilkan semua posts dalam urutan terbuka (newest first)
- Setiap post card menampilkan: nama poster, konten, tanggal dibuat
- Button "Create New Post" di bagian atas
- Setiap post memiliki button: View, Reply, Edit, Delete
- Jika post memiliki replies, ditampilkan di bawah post utama dengan indentasi
- Loading spinner saat fetching data dari API
- Error message jika gagal load data

*Fungsi yang bekerja:*
- `loadPosts()`: Fetch data dari GET /posts API
- `handleDelete(id)`: Delete post via DELETE /posts/:id API
- State management: `posts`, `loading`, `error`

---

== Halaman 2: Create New Post

#align(center)[
  #image("images/gambar2.png", width: 100%)
  
  _Gambar 2. Form untuk membuat post baru_
]

*Deskripsi:*
- Form dengan 2 input fields:
  - "Your Name" (text input, max 100 karakter)
  - "Content" (textarea, 5 baris, max 25000 karakter)
- Button "Create Post" (disabled saat submitting)
- Button "Cancel" untuk kembali ke homepage
- Placeholder text: "What's on your mind?"

*Fungsi yang bekerja:*
- `handleSubmit()`: POST data ke /posts API
- State management: `posterName`, `content`, `isSubmitting`
- Redirect ke homepage setelah sukses
- Alert notification saat berhasil/gagal

---

== Halaman 3: Post Details

#align(center)[
  #image("images/gambar3.png", width: 100%)
  
  _Gambar 3. Detail post dengan informasi lengkap_
]

*Deskripsi:*
- Judul "Post Details" di atas
- Button "Edit" dan "Back to Posts" di kanan atas
- Jika post adalah reply, tampilkan parent post di atas dengan border biru
- Card post utama dengan:
  - Nama poster (bold)
  - Tanggal created/updated
  - Konten post
  - ID post, created date, updated date (small text)
- Button "Reply" dan "Delete Post" di bawah
- Section "Replies" jika ada replies dengan counter (e.g., "Replies (2)")
- Setiap reply ditampilkan sebagai card terpisah

*Fungsi yang bekerja:*
- `loadPost()`: Fetch data dari GET /posts/:id API
- `handleDelete()`: Delete post via DELETE /posts/:id API
- Dynamic loading parent post jika `replyToId` ada
- State: `post`, `replyToPost`, `loading`

---

== Halaman 4: Edit Post

#align(center)[
  #image("images/gambar4.png", width: 100%)
  
  _Gambar 4. Form edit post dengan konten yang sudah ada_
]

*Deskripsi:*
- Judul "Edit Post"
- Form dengan 1 textarea berisi konten existing post
- Informasi read-only di bawah:
  - Posted by: [nama]
  - Created: [tanggal]
  - Last Updated: [tanggal]
- Button "Update Post" (disabled saat submitting)
- Button "Cancel" untuk kembali ke post details

*Fungsi yang bekerja:*
- `fetchPost()`: Load existing post via GET /posts/:id
- `handleSubmit()`: Update post via PUT /posts/:id API
- State: `post`, `content`, `loading`, `isSubmitting`
- Redirect ke post details setelah sukses

---

== Halaman 5: Reply to Post

#align(center)[
  #image("images/gambar5.png", width: 100%)
  
  _Gambar 5. Form reply dengan preview post yang akan di-reply_
]

*Deskripsi:*
- Judul "Reply to Post"
- Box preview post original (background abu-abu):
  - Label "Replying to:"
  - Nama poster original
  - Tanggal post original
  - Konten post original
- Form dengan 2 input:
  - "Your Name" (text input)
  - "Your Reply" (textarea dengan placeholder "Write your reply here...")
- Button "Post Reply" (disabled saat submitting)
- Button "Cancel" untuk kembali

*Fungsi yang bekerja:*
- `fetchPost()`: Load parent post via GET /posts/:id
- `handleSubmit()`: Create reply via POST /posts dengan `replyToId`
- State: `post`, `posterName`, `content`, `loading`, `isSubmitting`
- Redirect ke parent post details setelah sukses

---

== Halaman 6: Loading State

#align(center)[
  #image("images/gambar6.png", width: 100%)
  
  _Gambar 6. Spinner loading saat fetch data_
]

*Deskripsi:*
- Spinner/loading indicator di tengah halaman
- Text "Loading..." (jika ada)
- Muncul saat:
  - Initial page load
  - Fetching posts dari API
  - Fetching post details

---

== Halaman 7: Error State

#align(center)[
  #image("images/gambar7.png", width: 100%)
  
  _Gambar 7. Error message saat gagal fetch data_
]

*Deskripsi:*
- Alert box merah dengan:
  - Judul "Error"
  - Error message (e.g., "Failed to fetch posts")
  - Button "Try Again" untuk reload
- Muncul saat:
  - Network error
  - API endpoint tidak tersedia
  - Backend error response

#pagebreak()

= Perbandingan: Template Engine vs Client-Side Rendering

== Template Engine (Server-Side Rendering)

*Cara kerja:*
Template engine seperti EJS bekerja dengan cara render HTML langsung di server. Data dimasukkan ke dalam template, lalu hasilnya dikirim sebagai HTML lengkap ke browser pengguna.

*Kelebihan:*
- *SEO lebih baik:* Mesin pencari bisa langsung membaca konten HTML yang sudah jadi
- *Loading awal cepat:* Browser langsung terima halaman yang siap ditampilkan
- *Ringan untuk klien:* Tidak butuh JavaScript yang rumit, jadi bisa jalan di device lama
- *Deployment simpel:* Cukup deploy satu aplikasi, tidak perlu pisah frontend-backend

*Kekurangan:*
- *Harus refresh:* Setiap kali ada perubahan data, halaman harus dimuat ulang
- *Beban server tinggi:* Server harus render HTML setiap kali ada request
- *Kurang interaktif:* Susah bikin animasi atau interaksi yang smooth
- *Kode terikat:* Frontend dan backend jadi satu, susah kalau mau scale

== Client-Side Rendering (ReactJS)

*Cara kerja:*
React kirim HTML minimal ke browser, terus JavaScript-nya yang ambil data dari API dan render tampilan secara dinamis di browser pengguna.

*Kelebihan:*
- *Interaktif maksimal:* Pengalaman pakai aplikasi jadi smooth, gak perlu reload halaman
- *Pemisahan jelas:* Frontend dan backend terpisah lewat API, jadi bisa dikembangkan independen
- *Server ringan:* Server cuma perlu kirim data JSON, gak perlu render HTML
- *Komponen reusable:* Komponen React bisa dipakai ulang di berbagai tempat
- *State management gampang:* Hooks seperti `useState` dan `useEffect` bikin manage data jadi mudah

*Kekurangan:*
- *Loading awal lambat:* Browser harus download JavaScript dulu sebelum bisa tampilkan konten
- *SEO ribet:* Mesin pencari kadang susah baca konten yang di-render pakai JavaScript (tapi Next.js udah solve ini)
- *Lebih kompleks:* Harus ngerti framework, build tools, dan konsep-konsep baru
- *Butuh browser bagus:* Perlu browser modern yang support JavaScript dengan baik

== Pilihan untuk Proyek Ini

*Kesimpulan: Client-Side Rendering lebih cocok*

Untuk proyek posts management system ini, CSR dengan React (lewat Next.js) jadi pilihan yang lebih baik karena:

+ *UX modern:* Pengguna bisa create, edit, delete post tanpa reload halaman. Rasanya seperti pakai aplikasi mobile native

+ *Arsitektur API-first:* Frontend (Next.js) dan backend (NestJS) terpisah jelas. Bisa dikembangkan sama tim yang berbeda, atau bahkan bikin frontend lain (mobile app) yang pakai API yang sama

+ *State management simpel:* Pakai React hooks, manage loading state, error, dan update real-time jadi gampang tanpa ribet setup session di server

+ *Developer experience bagus:* TypeScript auto-complete bikin coding cepat, komponen bisa dipake ulang, dan banyak library npm yang bisa dipakai

+ *Scalable:* API backend bisa di-consume banyak klien (web, mobile, third-party) tanpa harus duplikasi kode

+ *Fleksibel:* Next.js kasih opsi SSR dan SSG kalau butuh, jadi masalah SEO dan loading awal bisa diatasi

*Kapan template engine lebih baik:*
- Website sederhana yang isinya banyak tulisan (blog, dokumentasi)
- Aplikasi lama yang gak praktis kalau di-rewrite dari nol
- Butuh prototype cepat dan gak mau ribet setup React
- Form yang kompleks dengan validasi server-side

= Testing dan Hasil

== Testing Backend API

Semua endpoint sudah dicoba dan jalan lancar:

✅ `GET /posts` - Ambil semua posts\
✅ `POST /posts` - Buat post baru\
✅ `GET /posts/:id` - Ambil post tertentu\
✅ `PUT /posts/:id` - Update post\
✅ `DELETE /posts/:id` - Hapus post\
✅ `GET /posts/:id/replies` - Ambil replies dari post

*Testing pakai:*
- PowerShell dengan command `Invoke-RestMethod`
- Semua operasi CRUD berhasil
- Fitur nested replies jalan dengan baik
- Cascade delete berfungsi (kalau parent post dihapus, replies-nya ikut kehapus)

== Testing Frontend Integration

✅ Homepage berhasil load posts dari API\
✅ Form create post kirim data ke backend\
✅ Edit post update data lewat API\
✅ Delete post hapus dari database\
✅ Reply functionality bisa bikin nested posts\
✅ Error handling dan loading states bekerja\
✅ CORS udah dikonfigurasi dengan benar

= Referensi

- NestJS Documentation: https://nestjs.com
- Next.js Documentation: https://nextjs.org
- React Documentation: https://react.dev
- Prisma ORM Documentation: https://www.prisma.io
- Bootstrap Documentation: https://getbootstrap.com
