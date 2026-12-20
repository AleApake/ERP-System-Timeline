# Product & UX Blueprint — Academic Project Timeline ERP

> Spesifikasi awal untuk website pengelolaan tugas kelompok, timeline akademik, persetujuan dosen, progres anggota, pengumpulan berkas, dan notifikasi email.

## 1. Tujuan Produk

Membangun satu ruang kerja akademik yang membuat dosen pembimbing, ketua kelompok, dan anggota memiliki sumber informasi yang sama mengenai:

- tugas utama dari dosen;
- pemecahan tugas utama menjadi subtask;
- penanggung jawab setiap tugas;
- deadline internal dan deadline kampus;
- progres, hambatan, revisi, dan pengambilalihan tugas;
- pengumpulan file sesuai format yang ditentukan;
- keputusan persetujuan dosen;
- pengingat otomatis melalui email yang mengarah langsung ke halaman terkait.

**Prinsip produk:** setiap tugas harus memiliki pemilik, status, tenggat, kriteria selesai, dan riwayat aktivitas. Hindari status atau progres yang hanya berupa angka tanpa bukti aktivitas.

---

## 2. Hierarki Akun dan Hak Akses

Gunakan Role-Based Access Control (RBAC). Role menentukan tindakan yang boleh dilakukan; kepemilikan kelompok dan tugas membatasi data yang dapat dilihat.

### 2.1 Dosen Pembimbing

**Wewenang**
- Membuat dan memberikan tugas utama kepada kelompok.
- Menentukan instruksi, output, kriteria penilaian, format file, dan deadline.
- Melihat rencana pemecahan tugas utama yang diajukan ketua kelompok.
- Menyetujui atau meminta revisi atas rencana tugas utama.
- Memberikan alasan wajib ketika meminta revisi.
- Melihat progres keseluruhan dan progres setiap anggota.
- Melihat file hasil pengumpulan dan memberikan feedback.
- Melihat riwayat perubahan, keterlambatan, serta aktivitas kelompok.

**Batasan**
- Tidak mengubah pembagian subtask secara langsung tanpa mekanisme yang tercatat.
- Keputusan approve/revise harus tersimpan sebagai aktivitas dengan waktu dan identitas pemberi keputusan.

### 2.2 Ketua Kelompok

**Wewenang**
- Melihat seluruh tugas utama, subtask, timeline, dan progres kelompok.
- Memecah tugas utama menjadi subtask.
- Mengajukan rencana subtask untuk direview dosen.
- Menentukan PIC, anggota pendukung, prioritas, estimasi durasi, dependensi, dan deadline subtask.
- Menentukan timeline internal berdasarkan milestone kampus.
- Memberikan subtask kepada dirinya sendiri maupun anggota.
- Mengubah pembagian tugas dengan menyimpan alasan dan riwayat perubahan.
- Menyetujui permintaan takeover dan menetapkan anggota pengganti.
- Memantau beban kerja anggota dan mengatur ulang pembagian tugas.
- Memeriksa kelengkapan hasil subtask sebelum tugas utama diserahkan.

**Batasan**
- Tidak dapat mengubah deadline kampus yang sudah ditetapkan tanpa mencatat perubahan sumber timeline.
- Tidak dapat menghapus riwayat tugas, approval, submission, atau takeover.
- Perubahan deadline harus memiliki alasan dan tercatat.

### 2.3 Anggota Kelompok

**Wewenang**
- Melihat timeline kelompok dan tugas yang relevan.
- Melihat daftar subtask yang ditugaskan kepadanya.
- Mengambil subtask yang ditawarkan untuk dikerjakan melalui tombol **Ambil Tugas**.
- Memulai, memperbarui progres, menambahkan catatan, dan melaporkan hambatan.
- Mengunggah hasil tugas sesuai format dan batas ukuran yang ditentukan.
- Mengajukan permintaan bantuan atau takeover.
- Menjadi sukarelawan mengambil alih tugas anggota lain jika ketua membuka kesempatan takeover.
- Melihat status review dan feedback atas submission miliknya.

**Batasan**
- Tidak dapat mengubah deadline, PIC, atau kriteria tugas.
- Tidak dapat mengambil alih tugas anggota lain secara sepihak.
- Tidak dapat menandai tugas selesai sebelum submission memenuhi aturan yang ditentukan.

### 2.4 Matriks Hak Akses Ringkas

| Aksi | Dosen | Ketua | Anggota |
|---|---:|---:|---:|
| Membuat tugas utama | Ya | Tidak | Tidak |
| Mengajukan rencana pemecahan tugas | Tidak | Ya | Tidak |
| Approve/revise rencana | Ya | Tidak | Tidak |
| Membuat dan membagi subtask | Tidak* | Ya | Tidak |
| Mengambil subtask terbuka | Tidak | Ya | Ya |
| Mengubah PIC/deadline | Tidak* | Ya | Tidak |
| Submit hasil subtask | Tidak | Ya | Ya |
| Review hasil subtask | Sesuai alur | Ya | Tidak |
| Melihat progres kelompok | Ya | Ya | Ya, sesuai kebijakan kelompok |
| Melihat riwayat aktivitas | Ya | Ya | Riwayat yang relevan |

\* Perubahan oleh dosen hanya melalui tindakan khusus yang tercatat, bila kebijakan akademik mengharuskannya.

---

## 3. Alur Kerja Utama

### 3.1 Dosen Membuat Tugas Utama

Form tugas utama minimal memuat:
- judul tugas;
- deskripsi dan instruksi;
- kelompok penerima;
- output/deliverable;
- kriteria selesai atau rubrik;
- format file yang diterima;
- batas ukuran file;
- deadline kampus;
- lampiran referensi;
- tanggal publikasi.

Status awal: `DRAFT` → `PUBLISHED`.

Ketika dipublikasikan, ketua kelompok menerima notifikasi di dashboard dan email.

### 3.2 Ketua Menyusun Rencana dan Subtask

Ketua membuka tugas utama lalu membuat breakdown pekerjaan. Setiap subtask berisi:
- judul dan deskripsi;
- PIC atau status belum ditetapkan;
- anggota pendukung (opsional);
- prioritas;
- estimasi durasi;
- deadline internal;
- dependensi terhadap subtask lain;
- checklist/kriteria selesai;
- format dan ketentuan file;
- estimasi beban kerja.

Ketua mengajukan rencana kepada dosen. Status rencana: `DRAFT` → `PENDING_REVIEW`.

### 3.3 Dosen Review dan Persetujuan

Dosen melihat rencana dalam tampilan review yang membandingkan:
- instruksi tugas utama;
- daftar subtask;
- pembagian PIC;
- urutan dan dependensi;
- deadline internal;
- kesesuaian dengan milestone kampus.

Aksi dosen:
- **Setujui Rencana** — status menjadi `APPROVED`.
- **Minta Revisi** — alasan wajib diisi; status menjadi `REVISION_REQUIRED`.

Alasan revisi harus spesifik dan dapat ditindaklanjuti. Ketua menerima notifikasi, memperbarui rencana, lalu mengajukan ulang. Simpan seluruh versi rencana dan keputusan sebelumnya.

### 3.4 Anggota Mengambil dan Mengerjakan Subtask

Dukung dua pola penugasan:
1. **Assigned:** ketua langsung menetapkan PIC.
2. **Open for claim:** ketua membuka subtask agar anggota yang memenuhi syarat dapat menekan **Ambil Tugas**.

Untuk pola open-for-claim:
- gunakan transaksi/locking agar dua anggota tidak berhasil mengambil slot yang sama;
- tampilkan status klaim secara langsung;
- ketua dapat menetapkan atau mengubah PIC;
- catat siapa yang mengambil tugas dan kapan.

Setelah PIC ditetapkan, anggota menekan **Mulai Tugas**. Status berubah menjadi `IN_PROGRESS`.

Anggota dapat:
- memperbarui progres;
- menambahkan komentar atau catatan;
- mengunggah draft;
- menandai hambatan;
- mengajukan bantuan/takeover.

### 3.5 Submission dan Review Internal

Submission harus terkait dengan versi tugas dan menyimpan:
- file;
- nama file dan tipe MIME;
- ukuran;
- versi submission;
- catatan pengumpulan;
- waktu unggah;
- pengunggah.

Alur status yang disarankan:
`NOT_STARTED` → `IN_PROGRESS` → `SUBMITTED` → `IN_REVIEW` → `APPROVED` atau `REVISION_REQUIRED`.

Jika direvisi, anggota dapat mengunggah versi baru. Versi lama tetap tersimpan dan dapat dilihat oleh pihak berwenang.

Ketua memeriksa subtask sebelum menyatakan tugas utama siap diserahkan kepada dosen. Bila dosen juga perlu menilai hasil akhir, buat status review dosen yang terpisah dari approval rencana kerja.

### 3.6 Takeover / Pengambilalihan Tugas

Sediakan alur yang jelas agar takeover tidak menghilangkan akuntabilitas.

1. Anggota PIC memilih **Minta Bantuan / Buka Takeover** dan mengisi alasan.
2. Ketua dapat membuka kesempatan sukarelawan kepada anggota lain.
3. Anggota lain menekan **Saya Bersedia Takeover**.
4. Ketua meninjau kapasitas, kompetensi, dan beban kerja calon pengganti.
5. Ketua menyetujui satu calon dan menetapkan tanggal efektif.
6. PIC lama, PIC baru, alasan, waktu, serta status pekerjaan saat perpindahan dicatat dalam audit log.

Jangan otomatis memindahkan tugas hanya karena seseorang menjadi sukarelawan. Persetujuan ketua tetap diperlukan. Simpan kontribusi PIC lama agar riwayat kerja tetap adil.

---

## 4. Sistem Timeline dan Aturan H-3

### 4.1 Milestone Kampus

Ketua memasukkan milestone resmi kampus, misalnya:
- Proposal Tahap 1 — 7 Mei;
- Proposal Tahap 2 — 21 Mei;
- Presentasi — 4 Juni;
- Pengumpulan final — 18 Juni.

Setiap milestone menyimpan nama, tanggal/jam, jenis output, sumber informasi, dan catatan perubahan.

### 4.2 Aturan Buffer H-3

**Aturan bisnis:** seluruh tugas internal yang menjadi prasyarat milestone kampus harus selesai paling lambat tiga hari kalender sebelum deadline kampus.

Contoh:
- Deadline kampus: 7 Mei.
- Deadline internal final: 4 Mei.
- Seluruh subtask yang menjadi prasyarat harus selesai dan lolos review internal paling lambat 4 Mei.

Rumus:
`internal_cutoff = campus_deadline - 3 calendar days`

Ketentuan yang perlu diputuskan:
- Apakah H-3 menggunakan hari kalender atau hari kerja? Rekomendasi awal: hari kalender, kecuali kebijakan akademik menentukan lain.
- Jika H-3 jatuh pada hari libur, apakah dimajukan ke hari kerja sebelumnya? Rekomendasi: ya, jika kalender akademik/libur nasional tersedia.
- Deadline internal tidak boleh melewati internal cutoff.
- Jika tugas utama membutuhkan waktu review dosen, sisihkan waktu review sebelum internal cutoff; jangan menghabiskan seluruh buffer untuk pekerjaan anggota.
- Jika milestone berubah, sistem menghitung ulang deadline yang terdampak, menampilkan simulasi perubahan, lalu meminta konfirmasi ketua. Jangan mengubah deadline secara diam-diam.

### 4.3 Perencanaan Mundur (Backward Planning)

Ketua sebaiknya menyusun jadwal dari milestone kampus ke belakang:
1. Tetapkan internal cutoff H-3.
2. Sisihkan waktu pemeriksaan ketua dan perbaikan.
3. Tentukan deadline subtask berdasarkan dependensi.
4. Tentukan tanggal mulai dan estimasi durasi.
5. Tampilkan jalur tugas yang berpotensi menghambat milestone.

Jika subtask saling bergantung, deadline subtask pendahulu harus lebih awal daripada subtask penerus. Sistem dapat memberi peringatan ketika dependensi tidak mungkin dipenuhi.

### 4.4 Tampilan Timeline

Sediakan beberapa mode:
- **Timeline/Gantt:** durasi, dependensi, milestone, dan deadline.
- **Calendar:** tampilan harian, mingguan, dan bulanan.
- **Kanban:** Not Started, In Progress, Submitted, In Review, Revision, Completed.
- **My Tasks:** daftar tugas personal berdasarkan prioritas dan tenggat.
- **Group Overview:** seluruh pekerjaan kelompok dan statusnya.

Gunakan indikator risiko yang bermakna:
- On track;
- At risk;
- Overdue;
- Blocked;
- Completed.

Jangan hanya mengandalkan warna. Sertakan label teks dan ikon/status yang dapat dibaca screen reader.

---

## 5. Progres, Beban Kerja, dan Risiko

### 5.1 Progres Tugas

Bedakan:
- **Status:** kondisi workflow tugas.
- **Progress:** estimasi kemajuan pekerjaan.
- **Evidence:** submission, checklist, atau aktivitas yang membuktikan kemajuan.

Jangan menghitung progres kelompok hanya dari rata-rata persentase manual. Gunakan bobot yang transparan, misalnya bobot subtask berdasarkan estimasi effort yang disetujui ketua. Tampilkan metode perhitungan.

### 5.2 Dashboard Ketua

Prioritaskan informasi:
- milestone kampus berikutnya;
- sisa hari menuju internal cutoff;
- tugas overdue dan at risk;
- subtask yang blocked;
- submission yang menunggu review;
- beban tugas per anggota;
- tugas yang belum memiliki PIC;
- perubahan dan takeover terbaru.

Sediakan filter berdasarkan anggota, milestone, prioritas, status, dan deadline.

### 5.3 Indikator Beban Kerja

Gunakan estimasi effort atau jam kerja, bukan sekadar jumlah tugas. Lima tugas kecil tidak selalu lebih berat daripada satu tugas besar.

Tampilkan beban sebagai indikator pendukung, bukan penilaian otomatis atas kinerja anggota. Berikan ruang bagi anggota untuk melaporkan kapasitas, hambatan, atau ketergantungan eksternal.

---

## 6. Email Notification System

Email harus menjadi pengingat yang membantu penerima melakukan tindakan, bukan sekadar pesan otomatis yang berulang.

### 6.1 Jenis Email

| Trigger | Penerima | Isi utama |
|---|---|---|
| Tugas utama dipublikasikan | Ketua | Instruksi dan tautan tugas |
| Rencana diajukan | Dosen | Ringkasan dan tombol review |
| Rencana disetujui | Ketua | Status approval dan langkah berikutnya |
| Rencana perlu revisi | Ketua | Alasan revisi dan tautan perbaikan |
| Subtask ditugaskan | Anggota | Detail tugas dan deadline |
| Subtask tersedia untuk diambil | Anggota terkait | Deskripsi dan tombol Ambil Tugas |
| Deadline mendekat | PIC | Sisa waktu dan tautan tugas |
| Tugas overdue | PIC dan ketua | Status keterlambatan dan tindakan |
| Submission diterima | Ketua | Tautan review |
| Submission direvisi | Anggota | Feedback dan tautan revisi |
| Takeover diajukan | Ketua | Permintaan dan tautan keputusan |
| Takeover disetujui | PIC lama dan baru | Perubahan penanggung jawab |
| Milestone kampus berubah | Seluruh pihak terdampak | Deadline lama, baru, dan dampaknya |

### 6.2 Jadwal Reminder

Default yang dapat dikonfigurasi:
- H-3 sebelum deadline internal;
- H-1;
- hari H pada jam yang ditentukan;
- setelah overdue, satu notifikasi tindak lanjut sesuai kebijakan.

Jangan mengirim reminder jika tugas sudah selesai, dibatalkan, atau tidak lagi menjadi tanggung jawab penerima. Hindari pengiriman berulang untuk event yang sama.

### 6.3 Struktur Email Atraktif

Gunakan layout email yang:
- responsive di desktop dan mobile;
- memiliki header identitas kampus/proyek;
- memiliki judul yang langsung menjelaskan konteks;
- menampilkan nama tugas, PIC, deadline, dan status;
- menggunakan satu CTA utama yang jelas;
- memiliki ringkasan tindakan yang perlu dilakukan;
- memiliki footer preferensi notifikasi dan kontak bantuan.

Hindari:
- terlalu banyak tombol;
- paragraf panjang;
- penggunaan emoji berlebihan;
- warna mencolok tanpa fungsi;
- subject generik seperti "Notification" atau "Reminder".

### 6.4 Contoh Email Reminder

**Subject:** `[ACTION REQUIRED] Subtask: Analisis Kebutuhan — Deadline 4 Mei`

Isi:

Halo, **[Nama Anggota]**.

Subtask yang menjadi tanggung jawab Anda akan mencapai deadline internal dalam **1 hari**.

**Analisis Kebutuhan**
- Proyek: Sistem Informasi Kelompok 01
- PIC: [Nama Anggota]
- Deadline internal: 4 Mei 2027, 23.59 WIB
- Status: In Progress
- Progres terakhir: 60%

**Tindakan berikutnya:** selesaikan pekerjaan dan unggah dokumen sesuai format yang ditentukan.

CTA: **Buka Subtask**

Jika terdapat hambatan atau Anda membutuhkan bantuan, laporkan melalui halaman tugas agar ketua kelompok dapat menindaklanjuti.

Salam,  
**Academic Project Workspace**

### 6.5 Deep Link dan Keamanan Email

- Setiap CTA mengarah ke halaman spesifik, misalnya `/tasks/{taskId}`.
- Penerima harus login sebelum melihat data atau melakukan tindakan.
- Jangan menaruh file privat, password, atau token akses permanen di URL.
- Jika menggunakan magic link, gunakan token sekali pakai, berumur pendek, dan dapat dicabut.
- Setelah login, arahkan pengguna kembali ke halaman yang dituju.
- Validasi ulang izin akses di server; menyembunyikan tombol di frontend bukan kontrol keamanan.
- Simpan status pengiriman, kegagalan, retry, dan provider message ID.
- Gunakan idempotency key agar event yang sama tidak mengirim email ganda.
- Terapkan retry dengan exponential backoff dan jitter untuk kegagalan sementara.
- Sediakan preferensi frekuensi notifikasi untuk email non-kritis; notifikasi yang diwajibkan kebijakan akademik harus dibedakan.

---

## 7. UI/UX dan Visual Direction

### 7.1 Karakter Visual

Arah desain: **Academic Productivity Workspace** — profesional, modern, fokus, dan tidak terasa seperti LMS lama.

Karakter:
- clean layout dengan whitespace cukup;
- tipografi mudah dibaca;
- warna status konsisten;
- dashboard berbasis informasi, bukan dekorasi;
- navigasi berdasarkan role;
- responsive untuk laptop, tablet, dan smartphone.

### 7.2 Struktur Navigasi

**Dosen**
- Dashboard
- Kelompok
- Tugas Utama
- Review & Approval
- Milestone
- Laporan Progres

**Ketua**
- Overview Kelompok
- Tugas Utama
- Subtasks
- Timeline
- Anggota & Beban Kerja
- Submission Review
- Takeover Requests
- Activity Log

**Anggota**
- My Tasks
- Group Timeline
- Submission
- Feedback
- Activity & Notifications

### 7.3 Komponen UI Penting

- Task detail drawer/panel;
- progress bar dengan label persentase dan status;
- Gantt/timeline;
- calendar;
- kanban board;
- file upload dengan drag-and-drop;
- file preview untuk tipe yang didukung;
- version history;
- approval panel;
- revision reason panel;
- activity timeline;
- notification center;
- workload overview;
- deadline countdown yang tidak menimbulkan kecemasan berlebihan.

### 7.4 Microcopy dan Interaksi

Gunakan teks tombol yang spesifik:
- Buat Tugas Utama
- Ajukan Rencana
- Setujui Rencana
- Minta Revisi
- Ambil Tugas
- Mulai Tugas
- Kirim Submission
- Minta Bantuan
- Bersedia Takeover
- Setujui Takeover
- Beri Feedback

Setiap tindakan penting harus memiliki:
- konfirmasi untuk tindakan yang berdampak besar;
- validasi input;
- loading state;
- success/error feedback;
- pencegahan double submission;
- jejak aktivitas.

### 7.5 Motion Design: GSAP, Motion, dan Lenis

Gunakan animasi sebagai penunjang orientasi dan feedback, bukan sebagai pusat perhatian.

**Motion (`motion/react`)**
- transisi dropdown, modal, drawer, dan accordion;
- hover/tap feedback pada tombol;
- perubahan status dan layout;
- toast/notification entrance dan exit;
- animasi ringan pada progress indicator.

**GSAP**
- animasi pengenalan dashboard saat pertama kali dibuka;
- animasi timeline/Gantt ketika rentang waktu berubah;
- reveal bertahap pada milestone atau ringkasan dashboard;
- visualisasi progress yang memang membutuhkan sinkronisasi scroll.

**Lenis**
- opsional untuk halaman landing/public information;
- untuk aplikasi ERP yang padat data, utamakan native scrolling agar navigasi, keyboard, tabel, dan area scroll tetap dapat diprediksi;
- jangan memaksakan smooth scrolling pada seluruh dashboard.

**Batasan motion**
- hindari parallax, horizontal scroll, custom cursor, dan animasi sinematik pada workflow inti;
- hormati `prefers-reduced-motion`;
- jangan menunda akses pengguna ke tugas hanya demi animasi;
- pastikan interaksi tetap cepat dan dapat digunakan dengan keyboard.

---

## 8. File Management dan Validasi

Format file ditentukan per tugas, bukan satu aturan global yang kaku.

Contoh format yang dapat diizinkan:
- PDF: `.pdf`;
- Word: `.doc`, `.docx`;
- Excel: `.xls`, `.xlsx`, `.csv`;
- Presentasi: `.ppt`, `.pptx`;
- Gambar: `.png`, `.jpg`, `.jpeg`.

Ketentuan:
- validasi ekstensi dan MIME type di server;
- verifikasi signature/magic bytes jika memungkinkan;
- batas ukuran file configurable;
- nama file disanitasi;
- file disimpan pada object storage/private storage, bukan direktori publik;
- akses unduh melalui authorization check atau signed URL berumur pendek;
- lakukan malware scanning sesuai kemampuan infrastruktur;
- simpan metadata, versi, uploader, dan timestamp;
- jangan menimpa submission sebelumnya.

---

## 9. Data Domain Minimum

Entitas inti yang disarankan:
- `users`
- `roles`
- `groups`
- `group_members`
- `projects`
- `main_tasks`
- `main_task_plan_versions`
- `subtasks`
- `task_assignees`
- `task_dependencies`
- `campus_milestones`
- `submissions`
- `submission_files`
- `reviews`
- `takeover_requests`
- `activity_logs`
- `notifications`
- `email_delivery_logs`
- `calendar_events` (jika kalender terintegrasi dibutuhkan)

Gunakan ID unik, foreign key, timestamp, dan soft-delete hanya jika memang dibutuhkan. Riwayat approval, submission, perubahan PIC, deadline, dan keputusan tidak boleh hilang karena perubahan data terkini.

---

## 10. Keamanan dan Keandalan

- Terapkan RBAC dan pemeriksaan kepemilikan resource di server untuk setiap endpoint.
- Terapkan prinsip least privilege.
- Gunakan autentikasi aman, session management, dan proteksi CSRF sesuai arsitektur.
- Validasi seluruh input di server.
- Lindungi upload dari file berbahaya, spoofing MIME, path traversal, dan akses publik tidak sah.
- Gunakan transaksi database untuk claim task, takeover, approval, dan perubahan status penting.
- Cegah race condition ketika dua anggota mengambil subtask yang sama.
- Simpan audit log untuk tindakan penting.
- Batasi percobaan login, upload, dan endpoint sensitif.
- Enkripsi koneksi; lindungi secret dan kredensial email di environment secret manager.
- Terapkan backup dan kebijakan retensi file/data.
- Jangan menganggap email terkirim berarti penerima telah membaca atau melakukan tugas.

---

## 11. Status Workflow yang Disarankan

### Tugas Utama
`DRAFT` → `PUBLISHED` → `PLAN_PENDING_REVIEW` → `PLAN_APPROVED` / `REVISION_REQUIRED` → `IN_PROGRESS` → `SUBMITTED` → `COMPLETED`

### Subtask
`UNASSIGNED` → `OPEN_FOR_CLAIM` / `ASSIGNED` → `IN_PROGRESS` → `SUBMITTED` → `IN_REVIEW` → `APPROVED` / `REVISION_REQUIRED` → `COMPLETED`

Status tambahan:
- `BLOCKED`
- `OVERDUE`
- `CANCELLED`

Status overdue sebaiknya dihitung dari deadline dan status aktif, bukan menggantikan status workflow utama. Contoh: tugas tetap `IN_PROGRESS` tetapi memiliki indikator `OVERDUE`.

---

## 12. Acceptance Criteria

Produk belum dianggap siap hanya karena halaman terlihat selesai. Minimal verifikasi skenario berikut:

1. Dosen membuat dan mempublikasikan tugas utama kepada kelompok yang benar.
2. Ketua membuat rencana subtask dan mengajukannya.
3. Dosen menyetujui rencana; status dan audit log berubah dengan benar.
4. Dosen meminta revisi tanpa alasan, dan sistem menolak pengajuan.
5. Ketua memperbaiki rencana dan mengajukan ulang; versi sebelumnya tetap tersedia.
6. Anggota mengambil subtask terbuka; dua anggota yang melakukan claim bersamaan tidak boleh sama-sama menjadi PIC.
7. Anggota mengunggah file dengan format yang benar.
8. Sistem menolak file yang tidak sesuai format atau melewati batas ukuran.
9. Anggota mengunggah revisi; versi submission lama tetap tersimpan.
10. Ketua menyetujui takeover; PIC dan riwayat tugas berubah secara atomik.
11. Deadline internal dihitung sesuai aturan H-3 dan perubahan milestone menghasilkan simulasi dampak.
12. Reminder tidak dikirim untuk tugas selesai atau dibatalkan.
13. Email CTA mengarah ke halaman benar dan tetap meminta autentikasi.
14. Pengguna tidak dapat mengakses tugas atau file kelompok lain dengan mengganti ID URL.
15. Semua tindakan penting tercatat dengan aktor, waktu, objek, dan perubahan.
16. Workflow inti dapat digunakan pada layar mobile dan dengan keyboard.

---

## 13. Rekomendasi Prioritas Pengembangan

### MVP — Wajib
1. Login dan role-based access.
2. Kelompok dan keanggotaan.
3. Tugas utama dosen.
4. Breakdown dan approval rencana ketua.
5. Pembuatan, pembagian, dan claim subtask.
6. Deadline, milestone, dan aturan H-3.
7. Progress dan submission file.
8. Email notification dasar.
9. Dashboard berbeda untuk setiap role.
10. Audit log dan kontrol akses.

### Phase 2 — Setelah MVP stabil
1. Takeover workflow lengkap.
2. Workload balancing.
3. Gantt chart dan dependensi.
4. File preview dan version comparison.
5. Laporan progres per anggota.
6. Template tugas dan milestone.
7. Integrasi kalender.
8. Preferensi notifikasi lanjutan.

### Phase 3 — Berdasarkan kebutuhan nyata
1. Analitik keterlambatan dan bottleneck.
2. Rekomendasi distribusi beban kerja berbasis data.
3. Integrasi kalender/email kampus.
4. Export laporan PDF/Excel.
5. Multi-project workspace.

Jangan membangun rekomendasi AI untuk pembagian tugas sebelum data kapasitas, estimasi effort, dan histori penyelesaian cukup konsisten.

---

## 14. Keputusan Produk yang Perlu Ditetapkan Sebelum Coding

1. Apakah satu akun dosen dapat membimbing banyak kelompok dan satu kelompok memiliki lebih dari satu dosen?
2. Apakah anggota boleh melihat semua tugas anggota lain atau hanya timeline dan tugas kelompok?
3. Apakah dosen hanya menyetujui rencana pemecahan tugas, atau juga harus menyetujui setiap hasil akhir subtask?
4. Apakah anggota boleh melakukan claim pada semua subtask terbuka, atau hanya subtask yang ditawarkan kepada mereka?
5. Apakah H-3 dihitung sebagai hari kalender atau hari kerja?
6. Apakah dosen/ketua dapat mengubah deadline setelah tugas berjalan? Siapa yang harus menyetujui perubahan?
7. Apakah email menggunakan SMTP kampus, Gmail/Google Workspace, atau transactional email provider?
8. Apakah sistem hanya untuk satu mata kuliah/proyek atau akan digunakan lintas mata kuliah dan semester?
9. Apakah file disimpan pada server sendiri atau object storage?
10. Apakah perlu komentar/chat per tugas, atau cukup activity log dan feedback submission?

**Rekomendasi keputusan awal:** bangun MVP dengan workflow dan audit trail yang kuat terlebih dahulu. Dashboard visual, animasi, dan analitik lanjutan harus mengikuti kebutuhan operasional, bukan mendahului validitas alur kerja.
