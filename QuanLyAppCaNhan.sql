CREATE DATABASE quan_ly_tai_chinh;
USE quan_ly_tai_chinh;


CREATE TABLE nguoi_dung (
    mauser INT AUTO_INCREMENT PRIMARY KEY,
    hoten VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    ngaytao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE danh_muc (
    madanhmuc INT AUTO_INCREMENT PRIMARY KEY,
    mauser INT NOT NULL,
    tendanhmuc VARCHAR(255) NOT NULL,
    loaidanhmuc VARCHAR(50) NOT NULL,

    CONSTRAINT fk_danhmuc_user
        FOREIGN KEY (mauser)
        REFERENCES nguoi_dung(mauser)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE INDEX idx_danhmuc_mauser
ON danh_muc(mauser);

-- =========================================
-- TABLE: vi_tien
-- =========================================
CREATE TABLE vi_tien (
    mavi INT AUTO_INCREMENT PRIMARY KEY,
    mauser INT NOT NULL,
    tenvi VARCHAR(255) NOT NULL,
    sodubandau DECIMAL(18,2) NOT NULL DEFAULT 0,
    loaitien VARCHAR(50) NOT NULL,

    CONSTRAINT chk_sodubandau
        CHECK (sodubandau >= 0),

    CONSTRAINT fk_vitien_user
        FOREIGN KEY (mauser)
        REFERENCES nguoi_dung(mauser)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE INDEX idx_vitien_mauser
ON vi_tien(mauser);


CREATE TABLE muc_tieu (
    mamuctieu INT AUTO_INCREMENT PRIMARY KEY,
    mauser INT NOT NULL,
    tenmuctieu VARCHAR(255) NOT NULL,
    sotienmuctieu DECIMAL(18,2) NOT NULL,
    hanchot DATE NOT NULL,

    CONSTRAINT chk_sotienmuctieu
        CHECK (sotienmuctieu > 0),

    CONSTRAINT fk_muctieu_user
        FOREIGN KEY (mauser)
        REFERENCES nguoi_dung(mauser)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE INDEX idx_muctieu_mauser
ON muc_tieu(mauser);


CREATE TABLE giao_dich_dinh_ki (
    magiaodichdinhki INT AUTO_INCREMENT PRIMARY KEY,
    mavi INT NOT NULL,
    mauser INT NOT NULL,
    madanhmuc INT NOT NULL,
    sotien DECIMAL(18,2) NOT NULL,
    loaigiaodich VARCHAR(50) NOT NULL,
    tansuat VARCHAR(50) NOT NULL,
    ngaybatdau DATE NOT NULL,
    ngayketthuc DATE NULL,

    CONSTRAINT chk_gddk_sotien
        CHECK (sotien > 0),

    CONSTRAINT chk_gddk_ngay
        CHECK (
            ngayketthuc IS NULL
            OR ngayketthuc >= ngaybatdau
        ),

    CONSTRAINT fk_gddk_vitien
        FOREIGN KEY (mavi)
        REFERENCES vi_tien(mavi)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_gddk_user
        FOREIGN KEY (mauser)
        REFERENCES nguoi_dung(mauser)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_gddk_danhmuc
        FOREIGN KEY (madanhmuc)
        REFERENCES danh_muc(madanhmuc)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE INDEX idx_gddk_mavi
ON giao_dich_dinh_ki(mavi);

CREATE INDEX idx_gddk_mauser
ON giao_dich_dinh_ki(mauser);

CREATE INDEX idx_gddk_madanhmuc
ON giao_dich_dinh_ki(madanhmuc);


CREATE TABLE ngan_sach (
    mangansach INT AUTO_INCREMENT PRIMARY KEY,
    mauser INT NOT NULL,
    madanhmuc INT NOT NULL,
    gioihantien DECIMAL(18,2) NOT NULL,
    thang INT NOT NULL,
    nam INT NOT NULL,

    CONSTRAINT chk_gioihantien
        CHECK (gioihantien > 0),

    CONSTRAINT chk_thang
        CHECK (thang BETWEEN 1 AND 12),

    CONSTRAINT chk_nam
        CHECK (nam >= 2000),

    CONSTRAINT uq_ngansach
        UNIQUE (mauser, madanhmuc, thang, nam),

    CONSTRAINT fk_ngansach_user
        FOREIGN KEY (mauser)
        REFERENCES nguoi_dung(mauser)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_ngansach_danhmuc
        FOREIGN KEY (madanhmuc)
        REFERENCES danh_muc(madanhmuc)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE INDEX idx_ngansach_mauser
ON ngan_sach(mauser);

CREATE INDEX idx_ngansach_madanhmuc
ON ngan_sach(madanhmuc);


CREATE TABLE giao_dich (
    magiaodich INT AUTO_INCREMENT PRIMARY KEY,
    mavi INT NOT NULL,
    mauser INT NOT NULL,
    madanhmuc INT NOT NULL,

    -- FK suy luận từ relationship "sinh ra"
    magiaodichdinhki INT NULL,

    loaigiaodich VARCHAR(50) NOT NULL,
    sotien DECIMAL(18,2) NOT NULL,
    mota TEXT NULL,
    ngaygiaodich DATETIME NOT NULL,
    ngaytao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_giaodich_sotien
        CHECK (sotien > 0),

    CONSTRAINT fk_giaodich_vitien
        FOREIGN KEY (mavi)
        REFERENCES vi_tien(mavi)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_giaodich_user
        FOREIGN KEY (mauser)
        REFERENCES nguoi_dung(mauser)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_giaodich_danhmuc
        FOREIGN KEY (madanhmuc)
        REFERENCES danh_muc(madanhmuc)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_giaodich_dinhki
        FOREIGN KEY (magiaodichdinhki)
        REFERENCES giao_dich_dinh_ki(magiaodichdinhki)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE INDEX idx_giaodich_mavi
ON giao_dich(mavi);

CREATE INDEX idx_giaodich_mauser
ON giao_dich(mauser);

CREATE INDEX idx_giaodich_madanhmuc
ON giao_dich(madanhmuc);

CREATE INDEX idx_giaodich_dinhki
ON giao_dich(magiaodichdinhki);

CREATE INDEX idx_giaodich_ngay
ON giao_dich(ngaygiaodich);