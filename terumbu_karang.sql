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
	constraint biota-laut_pk primary key (id_biota)
);
