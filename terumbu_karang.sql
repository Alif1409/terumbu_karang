-- Anggota Kelompok:
-- 1. Nadia Lailatun (24060125120011)
-- 2. Muhammad Rafa Arkazora Hidayat (2406125120015)
-- 3. Fatha Shaumu Muhammad Aliftha (24060125120024)
-- 4. Muhammad Reza Alfiansyah (24060125130051)
-- 5. Azka Hamda Abida (24060125140160)

-- Tabel Lokasi_Konservasi --
create table lokasi_konservasi (
    id_lokasi varchar2(20) not null,
    Nama_lokasi varchar2(50) not null,
    karakteristik clob not null,
    kondisi clob not null,
    constraint lokasi_konservasi_PK PRIMARY KEY (id_lokasi)
);

-- Tabel Zona --
create table Zona (
    id_lokasi varchar2(20) not null,
    id_zona varchar2(20) not null,
    nama_zona varchar2(50) not null,
    constraint zona_pk primary key (id_lokasi, id_zona),
    constraint zona_lokasi_fk foreign key (id_lokasi)
        references lokasi_konservasi (id_lokasi)
);

-- Tabel Titik_Pengamatan --
create table Titik_Pengamatan (
    id_lokasi varchar2(20) not null,
    id_zona varchar2(20) not null,
    id_titik varchar2(20) not null,
    nama_zona varchar2(50) not null,
    constraint titik_pengamatan_pk primary key (id_lokasi, id_zona, id_titik),
    constraint titik_pengamatan_fk foreign key (id_lokasi, id_zona)
        references Zona (id_lokasi, id_zona)
);

-- Tabel Jenis_Karang --
create Jenis_Karang (
    id_jenis_karang varchar2(20) not null,
    jenis_karang varchar2(50) not null,
    constraint jenis_karang_pk primary key (id_jenis_karang)
);

-- Tabel Biota_Laut --
create table Biota_Laut (
		id_biota varchar2(20) not null,
		kategori_biota varchar2(50) not null,
		nama_biota varchar2(50) not null,
	constraint biota_laut_pk primary key (id_biota)
);

-- Tabel Kondisi_Perairan --
create Table Kondisi_Perairan (
		id_pengukuran varchar2(20) not null,
		id_titik varchar2(20) not null,
		waktu_pengukuran timestamp not null,
		suhu number(4,2) not null,
		tingkat_keasaman number(3,2) not null,
		salinitas number(3,2) not null,
		kekeruhan number(5,2) not null,
		kondisi_lingkungan clob not null,
		constraint kondisi_perairan_pk primary key (id_pengukuran),
		constraint kondisi_perairan_fk foreign key (id_titik)
        	references Titik_Pengamatan (id_titik)
);

-- Tabel Kegiatan_Konservasi (supertype) --
create table Kegiatan_Konservasi (
		id_konservasi varchar2(20) not null,
    	waktu_konservasi TIMESTAMP not null,
    	jenis_kegiatan varchar2(15) not null,
    	id_laporan varchar2(20) not null,
    	constraint kegiatan_konservasi_pk primary key (id_konservasi),
    	constraint kegiatan_laporan_uk unique (id_laporan),
    	constraint kegiatan_laporan_fk foreign key (id_laporan)
        		references laporan (id_laporan),
    	constraint cek_jenis_kegiatan check (jenis_kegiatan in ('Survei', 'Restorasi'))
);

-- Tabel Kegiatan_Survei (subtype dari Kegiatan_Konservasi) --
create table Kegiatan_Survei (
		id_konservasi varchar2(20) not null,
		id_lokasi varchar2(20) not null,
		id_zona varchar2(20) not null,
    	id_titik varchar2(20) not null,
    	constraint kegiatan_survei_pk primary key (id_konservasi),
    	constraint survei_konservasi_fk foreign key (id_konservasi)
        		references kegiatan_konservasi (id_konservasi),
    	constraint cek_jenis_kegiatan check (jenis_kegiatan in ('Survei', 'Restorasi'))
);

-- Tabel Kegiatan_Restorasi (subtypw dari Kegiatan_Konservasi) --
create table Kegiatan_Restorasi (
		id_konservasi varchar2(20) not null,
		id_lokasi varchar2(20) not null,
		metode_restorasi varchar2(50) not null,
		jumlah_fragmen number(10) not null,
		constraint kegiatan_restorasi_pk primary key (id_konservasi),
		constraint restorasi_konservasi_fk foreign key (id_konservasi)
				references kegiatan_konservasi (id_konservasi),
		constraint restorasi_lokasi_fk foreign key (id_lokasi)
				references lokasi_konservasi (id_lokasi)
		constraint cek_jumlah_fragmen check (jumlah_fragmen > 0)
);

-- Tabel Hasil_Pengamatan --
create table Hasil_Pengamatan (
		id_pengamatan varchar(20) not null,
		jumlah_koloni number(10) not null,
		kondisi_koloni clob null,
		id_biota varchar2(20) not null,
		id_jenis_karang varchar2(20) not null,
		id_konservasi varchar2(20) not null,
		constraint hasil_pengamatan_pk primary key (id_pengamatan),
		constraint hasil_biota_fk foreign key (id_biota)
				references biota_laut (id_biota),
		constraint hasil_karang_fk foreign key (id_jenis_karang)
				references jenis_karang (id_jenis_karang),
		constraint hasil_survei_fk foreign key (id_konservasi)
				references kegiatan_survei (id_konservasi),
		constraint cek_jumlah_koloni check (jumlah_koloni >= 0)
);

-- Tabel Fasilitas_Pembibitan -- 
create table Fasilitas_Pembibitan (
		id_fasilitas varchar2(20) not null,
		nama_fasilitas varchar2(50) not null,
		lokasi_fasilitas varchar2(100) not null,
		kontak_fasilitas varchar2(20) not null,
		constraint fasilitas_pembibitan_pk primary key (id_fasilitas)
);

-- Tabel Fragmen_Karang --
create table Fragmen_Karang (
		id_fragmen varchar2(20) not null,
		id_jenis_karang varchar2(20) not null,
		id_fasilitas varchar2(20) null,
		id_konservasi varchar2(20) null,
		asal_fragmen varchar2(100) not null,
		constraint fragmen_karang_pk primary key (id_fragmen),
		constraint fragmen_karang_fk foreign key (id_jenis_karang)
				references jenis_karang (id_jenis_karang),
		constraint fragmen_fasilitas_fk foreign key (id_fasilitas)
				references fasilitas_pembibitan (id_fasilitas),
		constraint fragmen_restorasi_fk foreign key (id_konservasi)
				references kegiatan_restorasi (id_konservasi)
);

-- Tabel Personel --
create table Personel (
		id_personel varchar2(20) not null,
		nama_personel varchar2(50) not null,
		peran varchar2(30) not null,
		kontak_personel varchar2(20) not null,
		constraint personel_pk primary key (id_personel),
);

-- Tabel Peralatan --
create table Peralatan (
		id_peralatan varchar2(20) not null,
		nama_peralatan varchar(30) not null,
		constraint peralatan_pk primary key (id_peralatan)
);

-- Tabel Pemeriksaan_Peralatan--
create table Pemeriksaan_Peralatan (
		id_peralatan varchar2(20) not null,
		tanggal_pemeriksaan date not null,
		kondisi clob not null,
		constraint pemeriksaan_peralatan_pk primary key (id_peralatan, tanggal_pemeriksaan),
		constraint pemeriksaan_peralatan_fk foreign key (id_peralatan)
				references peralatan (id_peralatan)
);

-- Tabel Organisasi_Mitra --
create table Organisasi_Mitra (
		id_mitra varchar2(20) not null,
		nama_mitra varchar2(50) not null,
		kontak_mitra varchar2(20) not null,
		constraint organisasi_mitra_pk primary key (id_mitra)
);

-- Tabel Laporan --
create table Laporan (
		id_laporan varchar2(20) not null,
		tanggal_laporan date
);

-- Tabel Penugasan_Personel (intersection antara Personel dan Kegiatan_Konservasi) --
create table Penugasan_Personel (
		id_konservasi varchar2(20) not null,
		id_personel varchar2(20) not null,
		peran varchar2(50) not null,
		constraint penugasan_personel_pk primary key (id_konservasi, id_personel),
   		constraint penugasan_personel_fk foreign key (id_konservasi, id_personel)
        		references Zona (kegiatan)
);

-- Tabel Memperoleh_Dukungan_Dari (intersection antara Organisasi_Mitra dan Kegiatan_Konservasi) --
create table Memperoleh_Dukungan_Dari (
		id_konservasi varchar2(20) not null,
		id_mitra varchar2(20) not null,
		constraint dukungan_pk primary key (id_konservasi, id_mitra),
		constraint dukungan_konservasi_fk foreign key (id_konservasi)
				references kegiatan_konservasi (id_konservasi).
		constraint dukungan_mitra_fk foreign key (id_mitra)
				references kegiatan_konservasi (id_mitra)
);

-- Tabel Menggunakan (intersection antara Personel dan Peralatan) --
create table Menggunakan (
		id_personel varchar2(20) not null,
		id_peralatan varchar2(20) not null,
		constraint menggunakan_pk primary key (id_personel, id_peralatan),
		constraint menggunakan_personel_fk foreign key (id_personel)
				references personel (id_personel),
		constraint menggunakan_peralatan_fk foreign key (id_peralatan)
				references peralatan (id_peralatan)
);

insert into menggunakan values (
		('1344', '200'),
		('1234', '500'),
		('1455', '700'),
		('1345', '800')
);
