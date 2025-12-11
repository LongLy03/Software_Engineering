create database QuanTracMoiTruong 

CREATE TABLE NhanVien
(
  Hoten	NVARCHAR(50) NOT NULL,
  Ngaysinh DATE NOT NULL,
  MaNV VARCHAR(10) NOT NULL,
  Email VARCHAR(50) NOT NULL,
  MatKhau VARCHAR(20) NOT NULL,
  PRIMARY KEY (MaNV)
);

CREATE TABLE KhachHang
(
  MaKH VARCHAR(10) NOT NULL,
  TenCongty NVARCHAR(100) NOT NULL,
  Email VARCHAR(50) NOT NULL,
  DiaChi NVARCHAR(200) NOT NULL,
  SDT VARCHAR(10) NOT NULL,
  NguoiDaiDien NVARCHAR(50) NOT NULL,
  GhiChu NVARCHAR(200) NOT NULL,
  NganhCongNghiep NVARCHAR(50) NOT NULL,
  PRIMARY KEY (MaKH)
);

CREATE TABLE DonHang
(
  MaDH VARCHAR(10) NOT NULL,
  HanTraHang DATE NOT NULL,
  NgayXuatPhieuTraHang DATE NULL,
  NgayTaoDH DATE NOT NULL,
  MaKH VARCHAR(10) NOT NULL,
  Quy INT NOT NULL,
  PhieuTraHang VARBINARY(MAX) NULL,
  PRIMARY KEY (MaDH),
  FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH)
);

CREATE TABLE Mau
(
  Trangthai NVARCHAR(20) NULL,
  Ketqua NVARCHAR(20) NULL,
  MaNV VARCHAR(10) NOT NULL,
  MaDH VARCHAR(10) NOT NULL,
  ViTriLayMau NVARCHAR(50) NOT NULL,
  LoaiMau NVARCHAR(20) NOT NULL,
  FOREIGN KEY (MaNV) REFERENCES Nhanvien(MaNV),
  FOREIGN KEY (MaDH) REFERENCES DonHang(MaDH),
  PRIMARY KEY (MaNV, MaDH, ViTriLayMau)
);

CREATE TABLE LichSu
(
  MaNV VARCHAR(10) NOT NULL,
  ThoiGianChinhSua DATETIME NOT NULL,
  MaDH VARCHAR(10) NOT NULL,
  NoiDungChinhSua NVARCHAR(200) NOT NULL,
  FOREIGN KEY (MaNV) REFERENCES Nhanvien(MaNV),
  FOREIGN KEY (MaDH) REFERENCES DonHang(MaDH)
);

CREATE TABLE KhiThai
(
  CO FLOAT  NULL,
  NhietDo FLOAT  NULL,
  NO2 FLOAT  NULL,
  O2 FLOAT  NULL,
  Hg FLOAT  NULL,
  PM FLOAT  NULL,
  NH3 FLOAT  NULL,
  N_O FLOAT  NULL,
  ApSuat FLOAT  NULL,
  SO2 FLOAT  NULL,
  H2S FLOAT  NULL,
  MaNV VARCHAR(10) NOT NULL,
  MaDH VARCHAR(10) NOT NULL,
  ViTriLayMau NVARCHAR(50) NOT NULL,
  PRIMARY KEY (MaNV, MaDH, ViTriLayMau),
  FOREIGN KEY (MaNV, MaDH, ViTriLayMau) REFERENCES Mau(MaNV, MaDH, ViTriLayMau)
);

CREATE TABLE KhongKhi
(
  CO FLOAT  NULL,
  SO2 FLOAT  NULL,
  O3 FLOAT  NULL,
  PM10 FLOAT  NULL,
  PM2dot5 FLOAT  NULL,
  NhietDo FLOAT  NULL,
  NO2 FLOAT  NULL,
  MaNV VARCHAR(10) NOT NULL,
  MaDH VARCHAR(10) NOT NULL,
  ViTriLayMau NVARCHAR(50) NOT NULL,
  PRIMARY KEY (MaNV, MaDH, ViTriLayMau),
  FOREIGN KEY (MaNV, MaDH, ViTriLayMau) REFERENCES Mau(MaNV, MaDH, ViTriLayMau)
);

CREATE TABLE NuocMat
(
  TDS FLOAT  NULL,
  NhietDo FLOAT  NULL,
  pH FLOAT  NULL,
  PO4 FLOAT  NULL,
  NH4 FLOAT  NULL,
  tongP FLOAT  NULL,
  tongN FLOAT  NULL,
  TOC FLOAT  NULL,
  TSS FLOAT  NULL,
  COD FLOAT  NULL,
  DO FLOAT  NULL,
  NO3 FLOAT  NULL,
  MaNV VARCHAR(10) NOT NULL,
  MaDH VARCHAR(10) NOT NULL,
  ViTriLayMau NVARCHAR(50) NOT NULL,
  PRIMARY KEY (MaNV, MaDH, ViTriLayMau),
  FOREIGN KEY (MaNV, MaDH, ViTriLayMau) REFERENCES Mau(MaNV, MaDH, ViTriLayMau)
);

CREATE TABLE ChiTieuNuocMat
(
  TDS FLOAT NOT NULL,
  NhietDo FLOAT NOT NULL,
  pH FLOAT NOT NULL,
  PO4 FLOAT NOT NULL,
  NH4 FLOAT NOT NULL,
  tongP FLOAT NOT NULL,
  tongN FLOAT NOT NULL,
  TOC FLOAT NOT NULL,
  TSS FLOAT NOT NULL,
  COD FLOAT NOT NULL,
  DO FLOAT NOT NULL,
  NO3 FLOAT NOT NULL,
  MaNV VARCHAR(10) NOT NULL,
  MaDH VARCHAR(10) NOT NULL,
  ViTriLayMau NVARCHAR(50) NOT NULL,
  PRIMARY KEY (MaNV, MaDH, ViTriLayMau),
  FOREIGN KEY (MaNV, MaDH, ViTriLayMau) REFERENCES NuocMat(MaNV, MaDH, ViTriLayMau)
);

CREATE TABLE ChiTieuKK
(
  CO FLOAT NOT NULL,
  SO2 FLOAT NOT NULL,
  O3 FLOAT NOT NULL,
  PM10 FLOAT NOT NULL,
  PM2dot5 FLOAT NOT NULL,
  NhietDo FLOAT NOT NULL,
  NO2 FLOAT NOT NULL,
  MaNV VARCHAR(10) NOT NULL,
  MaDH VARCHAR(10) NOT NULL,
  ViTriLayMau NVARCHAR(50) NOT NULL,
  PRIMARY KEY (MaNV, MaDH, ViTriLayMau),
  FOREIGN KEY (MaNV, MaDH, ViTriLayMau) REFERENCES KhongKhi(MaNV, MaDH, ViTriLayMau)
);

CREATE TABLE ChiTieuKhiThai
(
  CO FLOAT NOT NULL,
  NhietDo FLOAT NOT NULL,
  NO2 FLOAT NOT NULL,
  O2 FLOAT NOT NULL,
  Hg FLOAT NOT NULL,
  PM FLOAT NOT NULL,
  NH3 FLOAT NOT NULL,
  N_O FLOAT NOT NULL,
  ApSuat FLOAT NOT NULL,
  SO2 FLOAT NOT NULL,
  H2S FLOAT NOT NULL,
  MaNV VARCHAR(10) NOT NULL,
  MaDH VARCHAR(10) NOT NULL,
  ViTriLayMau NVARCHAR(50) NOT NULL,
  PRIMARY KEY (MaNV, MaDH, ViTriLayMau),
  FOREIGN KEY (MaNV, MaDH, ViTriLayMau) REFERENCES KhiThai(MaNV, MaDH, ViTriLayMau)
);

--PROCEDURE
--TẠO MÃ KHÁCH HÀNG
CREATE PROCEDURE TaoMaKhachHang
    @TenCongTy NVARCHAR(255),
    @MaKH VARCHAR(10) OUTPUT
AS
BEGIN
    DECLARE @MaTam NVARCHAR(50) = ''
    DECLARE @ViTri INT = 1
    DECLARE @Tu NVARCHAR(50)
    
    WHILE @ViTri > 0
    BEGIN
        SET @ViTri = CHARINDEX(' ', @TenCongTy)
        
        IF @ViTri > 0
        BEGIN
            SET @Tu = LEFT(@TenCongTy, @ViTri - 1)
            SET @TenCongTy = LTRIM(SUBSTRING(@TenCongTy, @ViTri + 1, LEN(@TenCongTy)))
        END
        ELSE
        BEGIN
            SET @Tu = @TenCongTy
        END
        
        SET @MaTam = @MaTam + LEFT(@Tu, 1)
    END
    
    SET @MaKH = UPPER(@MaTam)
END;

--TẠO MÃ ĐƠN HÀNG TĂNG DẦN THEO SỐ NĂM
CREATE PROCEDURE TaoMaDH
    @NewCode NVARCHAR(10) OUTPUT
AS
BEGIN
    DECLARE @CurrentYear NVARCHAR(2)
    DECLARE @LastCode NVARCHAR(10)
    DECLARE @NextNumber INT

    SET @CurrentYear = RIGHT(YEAR(GETDATE()), 2)

    SELECT @LastCode = MAX(MaDH)
    FROM DonHang
    WHERE LEFT(MaDH, 2) = @CurrentYear

    IF @LastCode IS NULL
    BEGIN
        SET @NextNumber = 1
    END
    ELSE
    BEGIN
        SET @NextNumber = CONVERT(INT, RIGHT(@LastCode, 3)) + 1
    END

    SET @NewCode = @CurrentYear + '.' + RIGHT('000' + CONVERT(VARCHAR, @NextNumber), 3)
END


--TRIGGER
--THÊM MÃ KHÁCH HÀNG NGẪU NHIÊN VÀ KIỂM TRA XEM ĐÃ CÓ MÃ ĐÓ CHƯA
CREATE TRIGGER trg_BeforeInsertKhachHang
ON KhachHang
INSTEAD OF INSERT
AS
BEGIN
    DECLARE @MaKH NVARCHAR(50)
    DECLARE @NguoiDaiDien NVARCHAR(50), @TenCongTy NVARCHAR(100), @Email VARCHAR(50)
    DECLARE @DiaChi NVARCHAR(100), @NganhCongNghiep NVARCHAR(50), @SDT CHAR(10)
    DECLARE @GhiChu NVARCHAR(100)
    DECLARE @IsDuplicate BIT

    DECLARE cur CURSOR FOR 
    SELECT NguoiDaiDien, TenCongTy, Email, DiaChi, NganhCongNghiep, SDT, GhiChu 
    FROM Inserted

    OPEN cur
    FETCH NEXT FROM cur INTO @NguoiDaiDien, @TenCongTy, @Email, @DiaChi, @NganhCongNghiep, @SDT, @GhiChu

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @IsDuplicate = 1
        WHILE @IsDuplicate = 1
        BEGIN
            -- Gọi procedure TaoMaKhachHang để tạo mã khách hàng từ tên công ty
            EXEC TaoMaKhachHang @TenCongTy, @MaKH OUTPUT

            -- Kiểm tra mã khách hàng đã tồn tại trong bảng KhachHang hay chưa
            IF NOT EXISTS (SELECT 1 FROM KhachHang WHERE MaKH = @MaKH)
            BEGIN
                SET @IsDuplicate = 0
            END
            ELSE
            BEGIN
                -- Nếu mã bị trùng, thêm một số ngẫu nhiên vào cuối mã để tạo mã duy nhất
                SET @MaKH = @MaKH + CAST((ABS(CHECKSUM(NEWID())) % 100) AS NVARCHAR(2))
            END
        END

        INSERT INTO KhachHang (MaKH, NguoiDaiDien, TenCongTy, Email, DiaChi, NganhCongNghiep, SDT, GhiChu)
        VALUES (@MaKH, @NguoiDaiDien, @TenCongTy, @Email, @DiaChi, @NganhCongNghiep, @SDT, @GhiChu)

        FETCH NEXT FROM cur INTO @NguoiDaiDien, @TenCongTy, @Email, @DiaChi, @NganhCongNghiep, @SDT, @GhiChu
    END

    CLOSE cur
    DEALLOCATE cur
END


--THÊM ĐƠN HÀNG MỚI VÀO BẢNG DONHANG
CREATE TRIGGER trg_BeforeInsert_DonHang
ON DonHang
INSTEAD OF INSERT
AS
BEGIN
    DECLARE @NewAutoCode NVARCHAR(10)
    DECLARE @HanTraHang DATE
    DECLARE @NgayXuatPhieuTraHang DATE
    DECLARE @NgayTaoDH DATE
    DECLARE @MaKH NVARCHAR(10)
    DECLARE @Quy INT
    DECLARE @PhieuTraHang VARBINARY(MAX)

    -- Tạo mã đơn hàng tự động bằng procedure TaoMaDH
    EXEC TaoMaDH @NewAutoCode OUTPUT

    -- Lấy dữ liệu từ bảng Inserted
    SELECT 
        @HanTraHang = HanTraHang,
        @NgayXuatPhieuTraHang = NgayXuatPhieuTraHang,
        @NgayTaoDH = NgayTaoDH,
        @MaKH = MaKH,
        @Quy = Quy,
        @PhieuTraHang = PhieuTraHang
    FROM Inserted

    -- Kiểm tra sự tồn tại của khách hàng trước khi chèn
    IF NOT EXISTS (SELECT 1 FROM KhachHang WHERE MaKH = @MaKH)
    BEGIN
        RAISERROR('Mã khách hàng không tồn tại.', 16, 1)
        ROLLBACK TRANSACTION
        RETURN
    END

    -- Chèn dữ liệu vào bảng DonHang
    INSERT INTO DonHang (MaDH, HanTraHang, NgayXuatPhieuTraHang, NgayTaoDH, MaKH, Quy, PhieuTraHang)
    VALUES (@NewAutoCode, @HanTraHang, @NgayXuatPhieuTraHang, @NgayTaoDH, @MaKH, @Quy, @PhieuTraHang)
END

INSERT INTO NhanVien (Hoten, Ngaysinh, MaNV, Email, MatKhau)
VALUES
(N'Nguyen Van A', '1990-01-01', 'NV001', 'nv001@gmail.com', 'pass123'),
(N'Tran Thi B', '1992-02-02', 'NV002', 'nv002@gmail.com', 'pass123'),
(N'Le Minh C', '1991-03-03', 'NV003', 'nv003@gmail.com', 'pass123'),
(N'Pham Thu D', '1993-04-04', 'NV004', 'nv004@gmail.com', 'pass123'),
(N'Hoang Thi E', '1989-05-05', 'NV005', 'nv005@gmail.com', 'pass123'),
(N'Nguyen Thi F', '1990-06-06', 'NV006', 'nv006@gmail.com', 'pass123'),
(N'Tran Minh G', '1991-07-07', 'NV007', 'nv007@gmail.com', 'pass123'),
(N'Le Thi H', '1992-08-08', 'NV008', 'nv008@gmail.com', 'pass123'),
(N'Pham Minh I', '1993-09-09', 'NV009', 'nv009@gmail.com', 'pass123'),
(N'Hoang Minh J', '1988-10-10', 'NV010', 'nv010@gmail.com', 'pass123'),
(N'Nguyen Thi K', '1991-11-11', 'NV011', 'nv011@gmail.com', 'pass123'),
(N'Tran Thi L', '1990-12-12', 'NV012', 'nv012@gmail.com', 'pass123'),
(N'Le Minh M', '1992-01-13', 'NV013', 'nv013@gmail.com', 'pass123'),
(N'Pham Thi N', '1989-02-14', 'NV014', 'nv014@gmail.com', 'pass123'),
(N'Hoang Minh O', '1991-03-15', 'NV015', 'nv015@gmail.com', 'pass123'),
(N'Nguyen Thi P', '1990-04-16', 'NV016', 'nv016@gmail.com', 'pass123'),
(N'Tran Minh Q', '1993-05-17', 'NV017', 'nv017@gmail.com', 'pass123'),
(N'Le Thi R', '1992-06-18', 'NV018', 'nv018@gmail.com', 'pass123'),
(N'Pham Minh S', '1991-07-19', 'NV019', 'nv019@gmail.com', 'pass123'),
(N'Hoang Thi T', '1993-08-20', 'NV020', 'nv020@gmail.com', 'pass123'),
(N'Nguyen Minh U', '1990-09-21', 'NV021', 'nv021@gmail.com', 'pass123'),
(N'Tran Thi V', '1989-10-22', 'NV022', 'nv022@gmail.com', 'pass123'),
(N'Le Minh W', '1992-11-23', 'NV023', 'nv023@gmail.com', 'pass123'),
(N'Pham Thi X', '1991-12-24', 'NV024', 'nv024@gmail.com', 'pass123'),
(N'Hoang Minh Y', '1993-01-25', 'NV025', 'nv025@gmail.com', 'pass123'),
(N'Nguyen Thi Z', '1988-02-26', 'NV026', 'nv026@gmail.com', 'pass123'),
(N'Tran Minh AA', '1991-03-27', 'NV027', 'nv027@gmail.com', 'pass123'),
(N'Le Thi BB', '1992-04-28', 'NV028', 'nv028@gmail.com', 'pass123'),
(N'Pham Minh CC', '1990-05-29', 'NV029', 'nv029@gmail.com', 'pass123'),
(N'Hoang Thi DD', '1993-06-30', 'NV030', 'nv030@gmail.com', 'pass123'),
(N'Nguyen Minh EE', '1991-07-31', 'NV031', 'nv031@gmail.com', 'pass123'),
(N'Tran Thi FF', '1992-08-01', 'NV032', 'nv032@gmail.com', 'pass123'),
(N'Le Minh GG', '1990-09-02', 'NV033', 'nv033@gmail.com', 'pass123'),
(N'Pham Thi HH', '1993-10-03', 'NV034', 'nv034@gmail.com', 'pass123'),
(N'Hoang Minh II', '1991-11-04', 'NV035', 'nv035@gmail.com', 'pass123'),
(N'Nguyen Thi JJ', '1992-12-05', 'NV036', 'nv036@gmail.com', 'pass123'),
(N'Tran Minh KK', '1990-01-06', 'NV037', 'nv037@gmail.com', 'pass123'),
(N'Le Thi LL', '1991-02-07', 'NV038', 'nv038@gmail.com', 'pass123'),
(N'Pham Minh MM', '1993-03-08', 'NV039', 'nv039@gmail.com', 'pass123'),
(N'Hoang Thi NN', '1990-04-09', 'NV040', 'nv040@gmail.com', 'pass123'),
(N'Nguyen Minh OO', '1992-05-10', 'NV041', 'nv041@gmail.com', 'pass123'),
(N'Tran Thi PP', '1991-06-11', 'NV042', 'nv042@gmail.com', 'pass123'),
(N'Le Minh QQ', '1990-07-12', 'NV043', 'nv043@gmail.com', 'pass123'),
(N'Pham Thi RR', '1993-08-13', 'NV044', 'nv044@gmail.com', 'pass123'),
(N'Hoang Minh SS', '1991-09-14', 'NV045', 'nv045@gmail.com', 'pass123'),
(N'Nguyen Thi TT', '1992-10-15', 'NV046', 'nv046@gmail.com', 'pass123'),
(N'Tran Minh UU', '1990-11-16', 'NV047', 'nv047@gmail.com', 'pass123'),
(N'Le Thi VV', '1993-12-17', 'NV048', 'nv048@gmail.com', 'pass123'),
(N'Pham Minh WW', '1991-01-18', 'NV049', 'nv049@gmail.com', 'pass123'),
(N'Hoang Thi XX', '1992-02-19', 'NV050', 'nv050@gmail.com', 'pass123');

INSERT INTO KhachHang (MaKH, TenCongty, Email, DiaChi, SDT, NguoiDaiDien, GhiChu, NganhCongNghiep)
VALUES
('CTTCCN', N'Công ty TNHH Cung cấp nước', 'cttccn@gmail.com', N'12A Nguyễn Thị Minh Khai, TP Hồ Chí Minh', '0123456789', N'Nguyễn Văn A', N'Cung cấp nước sinh hoạt', N'Công nghiệp'),
('CTTNVC', N'Công ty TNHH Vận chuyển hàng hóa', 'cttnvc@gmail.com', N'25 Nguyễn Trãi, Hà Nội', '0123456790', N'Trần Minh B', N'Vận chuyển hàng hóa trong nước', N'Vận tải'),
('CTTCCT', N'Công ty TNHH Cơ khí chế tạo', N'cttcct@gmail.com', N'45 Lê Quang Đạo, Đà Nẵng', N'0123456791', N'Lê Thi Mai', N'Chế tạo thiết bị cơ khí', N'Sản xuất'),
('CTTCTB', N'Công ty TNHH Cung cấp Thực phẩm Bách Khoa', N'cttctb@gmail.com', N'67 Hoàng Văn Thụ, Hải Phòng', N'0123456792', N'Nguyễn Hoàng D', N'Thực phẩm chế biến sẵn', N'Thực phẩm'),
('CTTNDT', N'Công ty TNHH Dịch vụ Tư vấn', N'cttndt@gmail.com', N'89 Lý Thường Kiệt, Bình Dương', N'0123456793', N'Phạm Thanh C', N'Tư vấn doanh nghiệp', N'Dịch vụ'),
('CTTNVL', N'Công ty TNHH Nông sản Việt Long', N'cttnvl@gmail.com', N'123 Trần Hưng Đạo, Cần Thơ', N'0123456794', N'Trần Thi Thúy', N'Cung cấp nông sản xuất khẩu', N'Nông nghiệp'),
('CTTGVN', N'Công ty TNHH Gạch Vĩnh Nam', N'cttgvn@gmail.com', N'234 Quang Trung, Quảng Ninh', N'0123456795', N'Nguyễn Đình H', N'Sản xuất gạch xây dựng', N'Sản xuất'),
('CTTHQN', N'Công ty TNHH Hóa chất Quảng Nam', N'ctthqn@gmail.com', N'345 Nguyễn Tất Thành, Quảng Nam', N'0123456796', N'Lê Thi Lan', N'Sản xuất hóa chất công nghiệp', N'Hóa chất'),
('CTTTHH', N'Công ty TNHH Thực phẩm Hòa Hưng', N'cttthh@gmail.com', N'456 Cầu Giấy, Hà Nội', N'0123456797', N'Nguyễn Tuấn M', N'Cung cấp thực phẩm chế biến', N'Thực phẩm'),
('CTTMTT', N'Công ty TNHH Máy tính Trường Thịnh', N'cttmt@gmail.com', N'567 Trần Bình Trọng, Hồ Chí Minh', N'0123456798', N'Trần Minh H', N'Sửa chữa máy tính', N'Công nghệ'),
('CTTNTL', N'Công ty TNHH Nền tảng Lê Thảo', N'cttntl@gmail.com', N'678 Phan Bội Châu, Thái Nguyên', N'0123456799', N'Lê Tấn B', N'Phát triển nền tảng công nghệ', N'Công nghệ'),
('CTTTVT', N'Công ty TNHH Tư vấn và Thương mại', N'ctttvt@gmail.com', N'789 Nguyễn Huệ, Vũng Tàu', N'0123456800', N'Lê Thanh T', N'Dịch vụ tư vấn doanh nghiệp', N'Dịch vụ'),
('CTTVTA', N'Công ty TNHH Vật tư Á Châu', N'cttvta@gmail.com', N'890 Nguyễn Tri Phương, Quảng Bình', N'0123456801', N'Nguyễn Đức K', N'Cung cấp vật tư xây dựng', N'Xây dựng'),
('CTTMCB', N'Công ty TNHH Máy công cụ Bình Dương', N'cttmcb@gmail.com', N'101 Đại Lộ Bình Dương, Bình Dương', N'0123456802', N'Nguyễn Hoàng S', N'Sản xuất máy công cụ', N'Sản xuất'),
('CTTQTA', N'Công ty TNHH Quản trị Tài chính Ái Linh', N'cttqta@gmail.com', N'111 Trần Duy Hưng, Hà Nội', N'0123456803', N'Trần Ái L', N'Tư vấn tài chính doanh nghiệp', N'Tài chính'),
('CTTCTV', N'Công ty TNHH Chế tạo Vận tải', N'cttctv@gmail.com', N'121 Phan Chu Trinh, Huế', N'0123456804', N'Lê Đức H', N'Sản xuất các thiết bị vận tải', N'Công nghiệp'),
('CTTGNN', N'Công ty TNHH Giải pháp Năng lượng', 'cttgnn@gmail.com', N'132 Lê Lợi, Quảng Ngãi', '0123456805', N'Nguyễn Minh T', N'Cung cấp giải pháp năng lượng', N'Năng lượng'),
('CTTCKN', N'Công ty TNHH Công nghệ Kỹ thuật Nam', 'cttckn@gmail.com', N'143 Quang Trung, Quảng Trị', '0123456806', N'Trần Thị T', N'Kỹ thuật công nghệ cao', N'Công nghệ'),
('CTTVKC', N'Công ty TNHH Vật liệu Kim cương', 'cttvkc@gmail.com', N'154 Nguyễn Du, Cà Mau', '0123456807', N'Nguyễn Thị T', N'Vật liệu công nghiệp', N'Vật liệu'),
('CTTHTK', N'Công ty TNHH Hệ thống Kỹ thuật', 'ctthtk@gmail.com', N'165 Nguyễn Thị Minh Khai, TP Hồ Chí Minh', '0123456808', N'Lê Thị D', N'Cung cấp giải pháp hệ thống', N'Công nghệ'),
('CTTVT1', N'Công ty TNHH Vận tải 1 Nam Hải', 'cttvt1@gmail.com', N'187 Nguyễn Văn Cừ, Bắc Giang', '0123456810', N'Trần Tình H', N'Vận tải và giao nhận', N'Vận tải'),
('CTTVTB', N'Công ty TNHH Vật tư Thành Bình', 'cttvtb@gmail.com', N'198 Hùng Vương, Nha Trang', '0123456811', N'Nguyễn Hữu K', N'Cung cấp vật tư xây dựng', N'Vật liệu'),
('CTTMDT', N'Công ty TNHH Môi trường Đại Tín', 'cttmdt@gmail.com', N'209 Nguyễn Khuyến, Phú Yên', '0123456812', N'Lê Văn H', N'Dịch vụ môi trường', N'Môi trường'),
('CTTVS1', N'Công ty TNHH Vật tư Sài Gòn', 'cttvs1@gmail.com', N'220 Lê Quang Đạo, TP Hồ Chí Minh', '0123456813', N'Trần Bình T', N'Phân phối vật tư công nghiệp', N'Vật liệu'),
('CTTTAH', N'Công ty TNHH Thế giới Anh Hùng', 'ctttah@gmail.com', N'231 Quang Trung, Đà Nẵng', '0123456814', N'Nguyễn Văn P', N'Phân phối thiết bị điện tử', N'Công nghệ'),
('CTTHTP', N'Công ty TNHH Hưng Thịnh Phát', 'ctthtp@gmail.com', N'242 Cầu Giấy, Hà Nội', '0123456815', N'Phạm Minh P', N'Cung cấp vật liệu xây dựng', N'Xây dựng'),
('CTTKTK', N'Công ty TNHH Kỹ thuật Khoa Trí', 'cttktk@gmail.com', N'253 Hồ Tùng Mậu, Bến Tre', '0123456816', N'Nguyễn Thi H', N'Cung cấp giải pháp công nghệ', N'Công nghệ'),
('CTTTCN', N'Công ty TNHH Thực phẩm Châu Ngọc', 'ctttcn@gmail.com', N'264 Nguyễn Trãi, Thanh Hóa', '0123456817', N'Trần Quang M', N'Cung cấp thực phẩm nhập khẩu', N'Thực phẩm'),
('CTTVP1', N'Công ty TNHH Vật phẩm Quốc Tín', 'cttvp1@gmail.com', N'275 Trường Chinh, Vĩnh Phúc', '0123456818', N'Lê Đức L', N'Sản xuất vật liệu xây dựng', N'Vật liệu'),
('CTTBBK', N'Công ty TNHH Bảo Bảo Kiên', 'cttbbk@gmail.com', N'286 Nguyễn Văn Tâm, Hà Tĩnh', '0123456819', N'Nguyễn Quang D', N'Sản xuất các sản phẩm công nghiệp', N'Sản xuất'),
('CTTLCM', N'Công ty TNHH Liên Cường Minh', 'cttlcm@gmail.com', N'297 Nguyễn Đức Cảnh, Ninh Bình', '0123456820', N'Trần Hoàng H', N'Sản xuất đồ gỗ', N'Gỗ'),
('CTTSPS', N'Công ty TNHH Sản phẩm Sáng tạo', 'cttsps@gmail.com', N'308 Hồng Bàng, Thái Bình', '0123456821', N'Lê Minh C', N'Sản xuất các sản phẩm sáng tạo', N'Sản xuất'),
('CTTTPN', N'Công ty TNHH Thế Phú Nam', 'ctttpn@gmail.com', N'319 Nguyễn Thị Bích, Quảng Ngãi', '0123456822', N'Phạm Minh P', N'Phát triển công nghệ mới', N'Công nghệ'),
('CTTCCB', N'Công ty TNHH Cẩm Châu Bình', 'cttccb@gmail.com', N'330 Lê Thị Hồng, Quảng Nam', '0123456823', N'Nguyễn Thị H', N'Sản xuất thủ công mỹ nghệ', N'Thủ công mỹ nghệ'),
('CTTMAT', N'Công ty TNHH Mắt kính An Tâm', 'cttmat@gmail.com', N'341 Trần Quang Khải, Long An', '0123456824', N'Nguyễn Văn K', N'Bán và sửa chữa mắt kính', N'Bán lẻ'),
('CTTTDB', N'Công ty TNHH Tiến Đạt Bình', 'ctttdb@gmail.com', N'352 Trần Bình, Bắc Ninh', '0123456825', N'Lê Thi H', N'Kinh doanh và sửa chữa ô tô', N'Ô tô'),
('CTTFS1', N'Công ty TNHH FPT Software 1', 'cttfs1@gmail.com', N'363 Quang Trung, Bà Rịa - Vũng Tàu', '0123456826', N'Trần Thị M', N'Phát triển phần mềm', N'Công nghệ'),
('CTTSM1', N'Công ty TNHH Sản xuất Minh Nhật', 'cttsm1@gmail.com', N'374 Phan Đình Phùng, Kiên Giang', '0123456827', N'Nguyễn Hoàng T', N'Sản xuất thiết bị điện tử', N'Công nghệ'),
('CTTGDH', N'Công ty TNHH Giao dịch Đại Hưng', 'cttgd@gmail.com', N'385 Nguyễn Thị Lan, Bình Định', '0123456828', N'Trần Minh H', N'Dịch vụ giao nhận hàng hóa', N'Dịch vụ'),
('CTTLCB', N'Công ty TNHH Liên Cầu Bình', 'cttlcb@gmail.com', N'396 Bạch Đằng, Thừa Thiên Huế', '0123456829', N'Nguyễn Văn A', N'Kinh doanh các sản phẩm điện tử', N'Bán lẻ'),
('CTTTSH', N'Công ty TNHH Thương Mại Sài Gòn Hiệp', 'ctttsh@gmail.com', N'407 Trần Phú, Tây Ninh', '0123456830', N'Nguyễn Thanh V', N'Kinh doanh và phân phối thiết bị điện tử', N'Công nghệ'),
('CTTNVT', N'Công ty TNHH Nông Vật Tín', 'cttnvt@gmail.com', N'418 Hùng Vương, Vĩnh Long', '0123456831', N'Trần Thị L', N'Sản xuất và cung cấp nông sản', N'Nông nghiệp'),
('CTTNNT', N'Công ty TNHH Nghiên cứu và Năng lượng Tín', 'cttnnt@gmail.com', N'429 Nguyễn Công Trứ, Bình Dương', '0123456832', N'Lê Quang B', N'Nghiên cứu công nghệ năng lượng', N'Năng lượng'),
('CTTBDT', N'Công ty TNHH Bảo Dưỡng Thiết bị', 'cttbdt@gmail.com', N'440 Lý Thường Kiệt, Cần Thơ', '0123456833', N'Phạm Thị C', N'Dịch vụ bảo dưỡng máy móc công nghiệp', N'Dịch vụ'),
('CTTTPB', N'Công ty TNHH Thương mại Phúc Bình', 'ctttpb@gmail.com', N'451 Nguyễn Đình Chiểu, Hải Phòng', '0123456834', N'Trần Minh S', N'Kinh doanh thiết bị điện', N'Điện tử'),
('CTTHND', N'Công ty TNHH Hóa chất Nam Đức', 'ctthnd@gmail.com', N'462 Bùi Hữu Nghĩa, Nghệ An', '0123456835', N'Nguyễn Văn T', N'Sản xuất và cung cấp hóa chất công nghiệp', N'Hóa chất'),
('CTTNDC', N'Công ty TNHH Nông Dược Châu', 'cttndc@gmail.com', N'473 Nguyễn Trãi, Đồng Nai', '0123456836', N'Lê Thị A', N'Cung cấp thuốc trừ sâu và phân bón', N'Nông dược'),
('CTTTGT', N'Công ty TNHH Thế Giới Thực phẩm', 'ctttgt@gmail.com', N'484 Hồng Bàng, Bến Tre', '0123456837', N'Trần Quang L', N'Cung cấp thực phẩm chế biến sẵn', N'Thực phẩm'),
('CTTVTS', N'Công ty TNHH Vật tư Sài Gòn', 'cttvs@gmail.com', N'495 Nguyễn Trãi, Quảng Bình', '0123456838', N'Nguyễn Thị Q', N'Cung cấp vật tư cho ngành xây dựng', N'Vật liệu xây dựng'),
('CTTHMM', N'Công ty TNHH Máy Móc Minh Mẫn', 'ctthmm@gmail.com', N'506 Cầu Giấy, Hà Nội', '0123456839', N'Lê Thị T', N'Sản xuất và phân phối máy móc công nghiệp', N'Máy móc'),
('CTTTPL', N'Công ty TNHH Thực phẩm Phú Lâm', 'ctttpl@gmail.com', N'517 Trường Chinh, Đà Nẵng', '0123456840', N'Trần Quang B', N'Cung cấp thực phẩm sạch', N'Thực phẩm'),
('CTTSCL', N'Công ty TNHH Sản xuất Cơ khí Lập', 'cttscl@gmail.com', N'528 Nguyễn Thái Học, Phú Yên', '0123456841', N'Nguyễn Thi A', N'Sản xuất cơ khí chính xác', N'Cơ khí'),
('CTTBBL', N'Công ty TNHH Bảo Bảo Lâm', 'cttbb@gmail.com', N'539 Lê Đức Thọ, Bình Thuận', '0123456842', N'Lê Văn L', N'Dịch vụ bảo vệ và an ninh', N'Bảo vệ'),
('CTTNDK', N'Công ty TNHH Nông Dược Kiên', 'cttndk@gmail.com', N'550 Bạch Đằng, Bình Dương', '0123456843', N'Trần Minh N', N'Sản xuất và cung cấp thuốc bảo vệ thực vật', N'Nông nghiệp'),
('CTTVCP', N'Công ty TNHH Vận chuyển Cường Phát', 'cttvcp@gmail.com', N'561 Nguyễn Thiện Thuật, Hải Dương', '0123456844', N'Nguyễn Hữu D', N'Dịch vụ vận tải', N'Vận tải'),
('CTTGLN', N'Công ty TNHH Giải pháp Lợi Nhuận', 'cttgl@gmail.com', N'572 Quang Trung, Tây Ninh', '0123456845', N'Lê Thi Q', N'Cung cấp giải pháp công nghệ phần mềm', N'Công nghệ'),
('CTTDTD', N'Công ty TNHH Dịch vụ Thành Dũng', 'cttdtd@gmail.com', N'583 Trần Quang Khải, Hà Nam', '0123456846', N'Phạm Thi A', N'Dịch vụ khách sạn', N'Du lịch'),
('CTTHTS', N'Công ty TNHH Hữu Thắng Sài Gòn', 'ctthts@gmail.com', N'594 Nguyễn Tất Thành, Bình Định', '0123456847', N'Trần Thi H', N'Cung cấp các loại thiết bị điện tử', N'Điện tử'),
('CTTSXH', N'Công ty TNHH Sản xuất Hòa Hưng', 'cttsxh@gmail.com', N'605 Lý Nam Đế, Ninh Thuận', '0123456848', N'Nguyễn Thị V', N'Sản xuất các sản phẩm thủ công mỹ nghệ', N'Sản xuất'),
('CTTVNS', N'Công ty TNHH Vật liệu Ngọc Sơn', 'cttvns@gmail.com', N'616 Hoàng Văn Thụ, Đồng Nai', '0123456849', N'Nguyễn Thành L', N'Kinh doanh vật liệu xây dựng', N'Vật liệu xây dựng'),
('CTTSTH', N'Công ty TNHH Sản xuất Thắng Hưng', 'cttsth@gmail.com', N'627 Nguyễn Trường Tộ, Bình Phước', '0123456850', N'Trần Minh D', N'Sản xuất các thiết bị điện dân dụng', N'Sản xuất'),
('CTTVCT', N'Công ty TNHH Vật liệu Cường Thịnh', 'cttvtc@gmail.com', N'638 Nguyễn Đức Cảnh, Đà Nẵng', '0123456851', N'Nguyễn Lan H', N'Kinh doanh vật liệu xây dựng', N'Xây dựng'),
('CTTHTN', N'Công ty TNHH Hồng Thái Nam', 'ctthtn@gmail.com', N'649 Lý Thường Kiệt, Hòa Bình', '0123456852', N'Nguyễn Thị D', N'Sản xuất máy móc cơ khí', N'Cơ khí'),
('CTTTTC', N'Công ty TNHH Thương mại Thành Công', 'cttttc@gmail.com', N'660 Phạm Văn Đồng, Quảng Ninh', '0123456853', N'Trần Quang N', N'Kinh doanh thiết bị điện và điện tử', N'Thương mại'),
('CTTBGK', N'Công ty TNHH Bảo Giang Khoa', 'cttbgk@gmail.com', N'671 Nguyễn Hoàng, Thái Nguyên', '0123456854', N'Nguyễn Minh T', N'Kinh doanh và cung cấp thiết bị công nghiệp', N'Công nghiệp'),
('CTTTPC', N'Công ty TNHH Thực phẩm Phát Cường', 'ctttpc@gmail.com', N'682 Đại Cồ Việt, Hà Giang', '0123456855', N'Lê Thị L', N'Cung cấp thực phẩm chế biến sẵn', N'Thực phẩm'),
('CTTVNH', N'Công ty TNHH Vận tải Nam Hải', 'cttvnh@gmail.com', N'693 Cao Thắng, Lào Cai', '0123456856', N'Trần Thi L', N'Dịch vụ vận tải hàng hóa', N'Vận tải'),
('CTTSXD', N'Công ty TNHH Sản xuất Xuân Dương', 'cttsxd@gmail.com', N'704 Quốc Lộ 13, Quảng Trị', '0123456857', N'Nguyễn Văn B', N'Sản xuất và cung cấp vật liệu xây dựng', N'Xây dựng'),
('CTTNVD', N'Công ty TNHH Nông Vận Dũng', 'cttnvd@gmail.com', N'715 Đinh Tiên Hoàng, Long An', '0123456858', N'Lê Hữu K', N'Cung cấp nông sản và phân bón', N'Nông nghiệp'),
('CTTVMT', N'Công ty TNHH Vật tư Minh Tín', 'cttvmt@gmail.com', N'726 Trường Chinh, Sóc Trăng', '0123456859', N'Nguyễn Minh C', N'Kinh doanh vật tư ngành xây dựng', N'Vật liệu'),
('CTTNSG', N'Công ty TNHH Nông Sản Gia Lai', 'cttnsg@gmail.com', N'737 Trần Phú, Gia Lai', '0123456860', N'Trần Quang H', N'Sản xuất và cung cấp các sản phẩm nông sản', N'Nông sản'),
('CTTVLT', N'Công ty TNHH Vật liệu Long Tín', 'cttvlr@gmail.com', N'748 Lê Thị Hồng Gấm, Tiền Giang', '0123456861', N'Nguyễn Thị T', N'Cung cấp vật liệu xây dựng', N'Vật liệu'),
('CTTSTV', N'Công ty TNHH Sản xuất Thành Vũ', 'cttstv@gmail.com', N'770 Bạch Đằng, Lâm Đồng', '0123456863', N'Trần Hữu P', N'Sản xuất cơ khí và gia công các sản phẩm', N'Cơ khí'),
('CTTTST', N'Công ty TNHH Thương mại Sài Gòn', 'ctttst@gmail.com', N'792 Nguyễn Thái Học, Bình Định', '0123456865', N'Lê Thị N', N'Cung cấp các sản phẩm thiết bị điện tử', N'Thương mại'),
('CTTVTP', N'Công ty TNHH Vật tư Phú Tài', 'cttvtp@gmail.com', N'803 Phạm Văn Đồng, Bình Thuận', '0123456866', N'Nguyễn Văn T', N'Cung cấp vật tư ngành xây dựng', N'Vật liệu xây dựng'),
('CTTTND', N'Công ty TNHH Thực phẩm Nam Đô', 'ctttnd@gmail.com', N'814 Đại Lộ Bình Dương, Bình Phước', '0123456867', N'Trần Thi K', N'Sản xuất thực phẩm chế biến sẵn', N'Thực phẩm'),
('CTTVMH', N'Công ty TNHH Vật liệu Minh Hòa', 'cttvmh@gmail.com', N'825 Trần Bình Trọng, Tây Ninh', '0123456868', N'Nguyễn Thị Q', N'Cung cấp vật liệu xây dựng', N'Vật liệu'),
('CTTQHS', N'Công ty TNHH Quảng Hải Sơn', 'cttqhs@gmail.com', N'836 Nguyễn Minh Hoàng, Cà Mau', '0123456869', N'Lê Thi D', N'Kinh doanh vật liệu và thiết bị công nghiệp', N'Công nghiệp'),
('CTTNBL', N'Công ty TNHH Nông Bảo Lộc', 'cttnbl@gmail.com', N'847 Đại Lộ Nguyễn Lương Bằng, Lâm Đồng', '0123456870', N'Trần Thi L', N'Cung cấp nông sản và vật tư nông nghiệp', N'Nông nghiệp'),
('CTTVPNT', N'Công ty TNHH Vật liệu Phú Nhuận Thịnh', 'cttvpnt@gmail.com', N'858 Đường Lý Tự Trọng, Quảng Ngãi', '0123456871', N'Nguyễn Hữu H', N'Cung cấp các loại vật liệu xây dựng', N'Vật liệu'),
('CTTBNP', N'Công ty TNHH Bảo Ninh Phát', 'cttbnphat@gmail.com', N'869 Nguyễn Hữu Cảnh, An Giang', '0123456872', N'Nguyễn Thị M', N'Kinh doanh thiết bị điện công nghiệp', N'Thiết bị'),
('CTTVVQ', N'Công ty TNHH Vàng Vân Quỳnh', 'cttvvq@gmail.com', N'880 Trần Đại Nghĩa, Nghệ An', '0123456873', N'Lê Quang T', N'Khai thác và chế tác vàng', N'Vàng'),
('CTTTVH', N'Công ty TNHH Thương mại Vạn Hòa', 'ctttvh@gmail.com', N'891 Hà Huy Tập, Bạc Liêu', '0123456874', N'Nguyễn Quang K', N'Kinh doanh các sản phẩm gia dụng', N'Gia dụng'),
('CTTDSN', N'Công ty TNHH Đất Sài Gòn', 'cttdsn@gmail.com', N'902 Nguyễn Đức Cảnh, Sài Gòn', '0123456875', N'Nguyễn Hoàng P', N'Kinh doanh và phân phối vật liệu xây dựng', N'Xây dựng'),
('CTTVNQ', N'Công ty TNHH Vận tải Nam Quảng', 'cttvnq@gmail.com', N'924 Cao Bá Quát, Vĩnh Long', '0123456877', N'Nguyễn Quang L', N'Dịch vụ vận tải hàng hóa', N'Vận tải'),
('CTTSXG', N'Công ty TNHH Sản xuất Xuân Giang', 'cttsxg@gmail.com', N'935 Nguyễn Du, Quảng Bình', '0123456878', N'Trần Minh T', N'Sản xuất đồ gia dụng', N'Gia dụng'),
('CTTGD', N'Công ty TNHH Gạch Đỏ', 'cttgd@gmail.com', N'957 Trần Đại Nghĩa, Hải Phòng', '0123456880', N'Nguyễn Thị L', N'Sản xuất và phân phối gạch', N'Xây dựng'),
('CTTHT', N'Công ty TNHH Hồng Thái', 'cttht@gmail.com', N'968 Phan Chu Trinh, Bình Dương', '0123456881', N'Trần Hữu L', N'Kinh doanh vật liệu xây dựng', N'Vật liệu'),
('CTTVTC', N'Công ty TNHH Vật Tư Cường Thịnh', 'cttvtc@gmail.com', N'979 Lý Thường Kiệt, Thừa Thiên Huế', '0123456882', N'Nguyễn Thi D', N'Cung cấp vật liệu xây dựng', N'Vật liệu'),
('CTTBBN', N'Công ty TNHH Bảo Bình Nguyên', 'cttbbn@gmail.com', N'980 Đinh Tiên Hoàng, Bà Rịa – Vũng Tàu', '0123456883', N'Trần Quang K', N'Cung cấp các sản phẩm điện tử gia dụng', N'Điện tử'),
('CTTVPH', N'Công ty TNHH Vật Phẩm Hòa Bình', 'cttvph@gmail.com', N'1001 Nguyễn Thị Minh Khai, Đồng Nai', '0123456885', N'Nguyễn Tiến H', N'Kinh doanh thiết bị y tế', N'Y tế'),
('CTTHB', N'Công ty TNHH Hòa Bình', 'ctthb@gmail.com', N'1023 Đường Lê Lợi, Bắc Giang', '0123456887', N'Nguyễn Hồng T', N'Kinh doanh thiết bị điện tử', N'Điện tử'),
('CTTNV', N'Công ty TNHH Năng Vượng', 'cttnv@gmail.com', N'1034 Trường Chinh, Hải Dương', '0123456888', N'Trần Quang P', N'Sản xuất vật liệu xây dựng', N'Xây dựng'),
('CTTCKT', N'Công ty TNHH Cơ Khí Tiến Thành', 'cttckt@gmail.com', N'1045 Nguyễn Văn Linh, Hà Nam', '0123456889', N'Nguyễn Lan H', N'Sản xuất thiết bị cơ khí', N'Cơ khí'),
('CTTCT', N'Công ty TNHH Cơ Tinh Công', 'cttct@gmail.com', N'1056 Trần Thị Tâm, Sóc Trăng', '0123456890', N'Nguyễn Quang T', N'Sản xuất vật liệu xây dựng', N'Vật liệu'),
('CTTLC', N'Công ty TNHH Lợi Châu', 'cttlc@gmail.com', N'1067 Lý Thường Kiệt, Bình Phước', '0123456891', N'Trần Minh H', N'Cung cấp nguyên vật liệu xây dựng', N'Xây dựng'),
('CTTGV', N'Công ty TNHH Giải Pháp Việt', 'cttgv@gmail.com', N'1078 Hùng Vương, Hậu Giang', '0123456892', N'Nguyễn Thi K', N'Cung cấp giải pháp phần mềm', N'Công nghệ'),
('CTTVLD', N'Công ty TNHH Vận Tải Việt Long', 'cttvlld@gmail.com', N'1089 Trương Định, Kiên Giang', '0123456893', N'Nguyễn Thi T', N'Dịch vụ vận tải', N'Vận tải'),
('CTTSH', N'Công ty TNHH Sản Hưng', 'cttsh@gmail.com', N'1100 Đường Đoàn Văn Hạnh, Bình Định', '0123456894', N'Trần Lan P', N'Sản xuất thiết bị điện', N'Điện tử'),
('CTTNT', N'Công ty TNHH Nông Trường Thịnh', 'cttnt@gmail.com', N'1111 Phan Đình Phùng, Cà Mau', '0123456895', N'Nguyễn Hòa L', N'Cung cấp thiết bị nông nghiệp', N'Nông nghiệp'),
('CTTMT', N'Công ty TNHH Máy Tính Thịnh', 'cttmt@gmail.com', N'1122 Nguyễn Trãi, Quảng Ngãi', '0123456896', N'Trần Thị M', N'Kinh doanh máy tính', N'Công nghệ'),
('CTTQN', N'Công ty TNHH Quang Nam', 'cttqn@gmail.com', N'1144 Hoàng Diệu, Tiền Giang', '0123456898', N'Nguyễn Minh H', N'Sản xuất máy móc thiết bị', N'Máy móc'),
('CTTVH', N'Công ty TNHH Vàng Hưng', 'cttvh@gmail.com', N'1155 Trường Chinh, Nghệ An', '0123456899', N'Trần Thị B', N'Kinh doanh vàng bạc', N'Vàng'),
('CTTGH', N'Công ty TNHH Giải Hòa', 'cttgh@gmail.com', N'1166 Nguyễn An Ninh, Phú Yên', '0123456900', N'Nguyễn Quang V', N'Kinh doanh phần mềm và công nghệ', N'Công nghệ'),
('CTTDB', N'Công ty TNHH Đầu Bạc', 'cttdb@gmail.com', N'1177 Nguyễn Lương Bằng, Hải Dương', '0123456901', N'Trần Lan Q', N'Sản xuất vật liệu xây dựng', N'Vật liệu'),
('CTTBD', N'Công ty TNHH Bách Duy', 'cttbd@gmail.com', N'1188 Đại Lộ Nguyễn Du, Bình Dương', '0123456902', N'Nguyễn Minh T', N'Kinh doanh thiết bị điện', N'Điện'),
('CTTDM', N'Công ty TNHH Đất Mới', 'cttdm@gmail.com', N'1199 Quang Trung, Tây Ninh', '0123456903', N'Trần Thi T', N'Kinh doanh vật liệu', N'Vật liệu'),
('CTTTD', N'Công ty TNHH Thiết Bị Tân Dương', 'ctttd@gmail.com', N'1200 Đường Lê Lợi, Hà Nam', '0123456904', N'Nguyễn Thi K', N'Cung cấp thiết bị công nghiệp', N'Công nghiệp');

INSERT INTO DonHang (MaDH, HanTraHang, NgayXuatPhieuTraHang, NgayTaoDH, MaKH, Quy, PhieuTraHang)
VALUES
('24.001', '2024-01-16', NULL, '2024-01-01', 'CTTBBK', 1, NULL),
('24.002', '2024-01-31', NULL, '2024-01-16', 'CTTBBL', 1, NULL),
('24.003', '2024-02-01', NULL, '2024-01-17', 'CTTBBN', 1, NULL),
('24.004', '2024-02-02', NULL, '2024-01-18', 'CTTBD', 1, NULL),
('24.005', '2024-02-03', NULL, '2024-01-19', 'CTTBDT', 1, NULL),
('24.006', '2024-02-04', NULL, '2024-01-20', 'CTTBGK', 1, NULL),
('24.007', '2024-02-05', NULL, '2024-01-21', 'CTTBNP', 1, NULL),
('24.008', '2024-02-06', NULL, '2024-01-22', 'CTTCCB', 1, NULL),
('24.009', '2024-02-07', NULL, '2024-01-23', 'CTTCCN', 1, NULL),
('24.010', '2024-02-08', NULL, '2024-01-24', 'CTTCCT', 1, NULL),
('24.011', '2024-02-09', NULL, '2024-01-25', 'CTTCKN', 1, NULL),
('24.012', '2024-02-10', NULL, '2024-01-26', 'CTTCKT', 1, NULL),
('24.013', '2024-02-11', NULL, '2024-01-27', 'CTTCT', 1, NULL),
('24.014', '2024-02-12', NULL, '2024-01-28', 'CTTCTB', 1, NULL),
('24.015', '2024-02-13', NULL, '2024-01-29', 'CTTCTV', 1, NULL),
('24.016', '2024-02-14', NULL, '2024-01-30', 'CTTDB', 1, NULL),
('24.017', '2024-02-15', NULL, '2024-01-31', 'CTTDM', 1, NULL),
('24.018', '2024-02-16', NULL, '2024-02-01', 'CTTDSN', 1, NULL),
('24.019', '2024-02-17', NULL, '2024-02-02', 'CTTDTD', 1, NULL),
('24.020', '2024-02-18', NULL, '2024-02-03', 'CTTFS1', 1, NULL),
('24.021', '2024-04-15', NULL, '2024-04-01', 'CTTGD', 2, NULL),
('24.022', '2024-04-16', NULL, '2024-04-02', 'CTTGDH', 2, NULL),
('24.023', '2024-04-17', NULL, '2024-04-03', 'CTTGH', 2, NULL),
('24.024', '2024-04-18', NULL, '2024-04-04', 'CTTGLN', 2, NULL),
('24.025', '2024-04-19', NULL, '2024-04-05', 'CTTGNN', 2, NULL),
('24.026', '2024-04-20', NULL, '2024-04-06', 'CTTGV', 2, NULL),
('24.027', '2024-04-21', NULL, '2024-04-07', 'CTTGVN', 2, NULL),
('24.028', '2024-04-22', NULL, '2024-04-08', 'CTTHB', 2, NULL),
('24.029', '2024-04-23', NULL, '2024-04-09', 'CTTHMM', 2, NULL),
('24.030', '2024-04-24', NULL, '2024-04-10', 'CTTHND', 2, NULL),
('24.031', '2024-04-25', NULL, '2024-04-11', 'CTTHQN', 2, NULL),
('24.032', '2024-04-26', NULL, '2024-04-12', 'CTTHT', 2, NULL),
('24.033', '2024-04-27', NULL, '2024-04-13', 'CTTHTK', 2, NULL),
('24.034', '2024-04-28', NULL, '2024-04-14', 'CTTHTN', 2, NULL),
('24.035', '2024-04-29', NULL, '2024-04-15', 'CTTHTP', 2, NULL),
('24.036', '2024-04-30', NULL, '2024-04-16', 'CTTHTS', 2, NULL),
('24.037', '2024-05-01', NULL, '2024-04-17', 'CTTKTK', 2, NULL),
('24.038', '2024-05-02', NULL, '2024-04-18', 'CTTLC', 2, NULL),
('24.039', '2024-05-03', NULL, '2024-04-19', 'CTTLCB', 2, NULL),
('24.040', '2024-05-04', NULL, '2024-04-20', 'CTTLCM', 2, NULL),
('24.041', '2024-05-05', NULL, '2024-04-21', 'CTTMAT', 2, NULL),
('24.042', '2024-05-06', NULL, '2024-04-22', 'CTTMCB', 2, NULL),
('24.043', '2024-05-07', NULL, '2024-04-23', 'CTTMDT', 2, NULL),
('24.044', '2024-05-08', NULL, '2024-04-24', 'CTTMT', 2, NULL),
('24.045', '2024-05-09', NULL, '2024-04-25', 'CTTMTT', 2, NULL),
('24.046', '2024-05-10', NULL, '2024-04-26', 'CTTNBL', 2, NULL),
('24.047', '2024-05-11', NULL, '2024-04-27', 'CTTNDC', 2, NULL),
('24.048', '2024-05-12', NULL, '2024-04-28', 'CTTNDK', 2, NULL),
('24.049', '2024-05-13', NULL, '2024-04-29', 'CTTNDT', 2, NULL),
('24.050', '2024-05-14', NULL, '2024-04-30', 'CTTNNT', 2, NULL),
('24.051', '2024-07-15', NULL, '2024-07-01', 'CTTNSG', 3, NULL),
('24.052', '2024-07-16', NULL, '2024-07-02', 'CTTNT', 3, NULL),
('24.053', '2024-07-17', NULL, '2024-07-03', 'CTTNTL', 3, NULL),
('24.054', '2024-07-18', NULL, '2024-07-04', 'CTTNV', 3, NULL),
('24.055', '2024-07-19', NULL, '2024-07-05', 'CTTNVC', 3, NULL),
('24.056', '2024-07-20', NULL, '2024-07-06', 'CTTNVD', 3, NULL),
('24.057', '2024-07-21', NULL, '2024-07-07', 'CTTNVL', 3, NULL),
('24.058', '2024-07-22', NULL, '2024-07-08', 'CTTNVT', 3, NULL),
('24.059', '2024-07-23', NULL, '2024-07-09', 'CTTQHS', 3, NULL),
('24.060', '2024-07-24', NULL, '2024-07-10', 'CTTQN', 3, NULL),
('24.061', '2024-07-25', NULL, '2024-07-11', 'CTTQTA', 3, NULL),
('24.062', '2024-07-26', NULL, '2024-07-12', 'CTTSCL', 3, NULL),
('24.063', '2024-07-27', NULL, '2024-07-13', 'CTTSH', 3, NULL),
('24.064', '2024-07-28', NULL, '2024-07-14', 'CTTSM1', 3, NULL),
('24.065', '2024-07-29', NULL, '2024-07-15', 'CTTSPS', 3, NULL),
('24.066', '2024-07-30', NULL, '2024-07-16', 'CTTSTH', 3, NULL),
('24.067', '2024-07-31', NULL, '2024-07-17', 'CTTSTV', 3, NULL),
('24.068', '2024-08-01', NULL, '2024-07-18', 'CTTSXD', 3, NULL),
('24.069', '2024-08-02', NULL, '2024-07-19', 'CTTSXG', 3, NULL),
('24.070', '2024-08-03', NULL, '2024-07-20', 'CTTSXH', 3, NULL),
('24.071', '2024-10-15', NULL, '2024-10-01', 'CTTTAH', 4, NULL),
('24.072', '2024-10-16', NULL, '2024-10-02', 'CTTTCN', 4, NULL),
('24.073', '2024-10-17', NULL, '2024-10-03', 'CTTTD', 4, NULL),
('24.074', '2024-10-18', NULL, '2024-10-04', 'CTTTDB', 4, NULL),
('24.075', '2024-10-19', NULL, '2024-10-05', 'CTTTGT', 4, NULL),
('24.076', '2024-10-20', NULL, '2024-10-06', 'CTTTHH', 4, NULL),
('24.077', '2024-10-21', NULL, '2024-10-07', 'CTTTND', 4, NULL),
('24.078', '2024-10-22', NULL, '2024-10-08', 'CTTTPB', 4, NULL),
('24.079', '2024-10-23', NULL, '2024-10-09', 'CTTTPC', 4, NULL),
('24.080', '2024-10-24', NULL, '2024-10-10', 'CTTTPL', 4, NULL),
('24.081', '2024-10-25', NULL, '2024-10-11', 'CTTTPN', 4, NULL),
('24.082', '2024-10-26', NULL, '2024-10-12', 'CTTTSH', 4, NULL),
('24.083', '2024-10-27', NULL, '2024-10-13', 'CTTTST', 4, NULL),
('24.084', '2024-10-28', NULL, '2024-10-14', 'CTTTTC', 4, NULL),
('24.085', '2024-10-29', NULL, '2024-10-15', 'CTTTVH', 4, NULL),
('24.086', '2024-10-30', NULL, '2024-10-16', 'CTTTVT', 4, NULL),
('24.087', '2024-10-31', NULL, '2024-10-17', 'CTTVCP', 4, NULL),
('24.088', '2024-11-01', NULL, '2024-10-18', 'CTTVCT', 4, NULL),
('24.089', '2024-11-02', NULL, '2024-10-19', 'CTTVH', 4, NULL),
('24.090', '2024-11-03', NULL, '2024-10-20', 'CTTVKC', 4, NULL),
('24.091', '2024-11-04', NULL, '2024-10-21', 'CTTVLD', 4, NULL),
('24.092', '2024-11-05', NULL, '2024-10-22', 'CTTVLT', 4, NULL),
('24.093', '2024-11-06', NULL, '2024-10-23', 'CTTVMH', 4, NULL),
('24.094', '2024-11-07', NULL, '2024-10-24', 'CTTVMT', 4, NULL),
('24.095', '2024-11-08', NULL, '2024-10-25', 'CTTVNH', 4, NULL),
('24.096', '2024-11-09', NULL, '2024-10-26', 'CTTVNQ', 4, NULL),
('24.097', '2024-11-10', NULL, '2024-10-27', 'CTTVNS', 4, NULL),
('24.098', '2024-11-11', NULL, '2024-10-28', 'CTTVP1', 4, NULL),
('24.099', '2024-11-12', NULL, '2024-10-29', 'CTTVPH', 4, NULL),
('24.100', '2024-11-13', NULL, '2024-10-30', 'CTTVPNT', 4, NULL),
('24.101', '2024-11-14', NULL, '2024-10-31', 'CTTVS1', 4, NULL),
('24.102', '2024-11-15', NULL, '2024-11-01', 'CTTVT1', 4, NULL),
('24.103', '2024-11-16', NULL, '2024-11-02', 'CTTVTA', 4, NULL),
('24.104', '2024-11-17', NULL, '2024-11-03', 'CTTVTB', 4, NULL),
('24.105', '2024-11-18', NULL, '2024-11-04', 'CTTVTC', 4, NULL),
('24.106', '2024-11-19', NULL, '2024-11-05', 'CTTVTP', 4, NULL),
('24.107', '2024-11-20', NULL, '2024-11-06', 'CTTVTS', 4, NULL),
('24.108', '2024-11-21', NULL, '2024-11-07', 'CTTVVQ', 4, NULL);

-- Chèn dữ liệu mẫu cho bảng Mau
INSERT INTO Mau (Trangthai, Ketqua, MaNV, MaDH, ViTriLayMau, LoaiMau)
VALUES
-- Dữ liệu cho đơn hàng 24.001
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV005', '24.001', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV010', '24.001', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV015', '24.001', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.002
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV020', '24.002', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV025', '24.002', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.003
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV030', '24.003', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV035', '24.003', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV040', '24.003', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.004
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV045', '24.004', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV050', '24.004', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.005
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV003', '24.005', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV008', '24.005', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV013', '24.005', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.006
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV018', '24.006', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV023', '24.006', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.007
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV028', '24.007', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV033', '24.007', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV038', '24.007', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.008
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV043', '24.008', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV048', '24.008', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.009
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV001', '24.009', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV006', '24.009', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.010
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV011', '24.010', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV016', '24.010', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV021', '24.010', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.011
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV005', '24.011', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV010', '24.011', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV015', '24.011', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.012
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV020', '24.012', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV025', '24.012', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.013
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV030', '24.013', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV035', '24.013', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV040', '24.013', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.014
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV045', '24.014', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV001', '24.014', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.015
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV006', '24.015', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV011', '24.015', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.016
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV016', '24.016', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV021', '24.016', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.017
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV026', '24.017', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV031', '24.017', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV036', '24.017', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.018
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV041', '24.018', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV046', '24.018', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.019
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV002', '24.019', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV007', '24.019', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.020
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV012', '24.020', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV017', '24.020', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV022', '24.020', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.021
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV002', '24.021', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV009', '24.021', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV014', '24.021', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.022
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV017', '24.022', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV024', '24.022', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.023
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV031', '24.023', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV036', '24.023', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV041', '24.023', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.024
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV045', '24.024', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV003', '24.024', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.025
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV008', '24.025', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV013', '24.025', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.026
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV019', '24.026', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV027', '24.026', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.027
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV032', '24.027', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV038', '24.027', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV044', '24.027', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.028
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV001', '24.028', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV005', '24.028', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.029
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV010', '24.029', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV015', '24.029', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.030
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV020', '24.030', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV026', '24.030', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV030', '24.030', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.031
(N'Đã hoàn thànhu', N'Đạt yêu cầu', 'NV012', '24.031', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV023', '24.031', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV034', '24.031', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.032
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV006', '24.032', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV017', '24.032', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.033
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV021', '24.033', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV031', '24.033', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV040', '24.033', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.034
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV008', '24.034', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV019', '24.034', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.035
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV027', '24.035', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV005', '24.035', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.036
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV015', '24.036', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV009', '24.036', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.037
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV029', '24.037', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV004', '24.037', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV037', '24.037', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.038
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV013', '24.038', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV025', '24.038', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.039
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV001', '24.039', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV033', '24.039', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.040
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV041', '24.040', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV018', '24.040', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV020', '24.040', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.041
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV010', '24.041', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV020', '24.041', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV030', '24.041', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.042
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV011', '24.042', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV021', '24.042', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.043
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV012', '24.043', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV022', '24.043', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV032', '24.043', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.044
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV013', '24.044', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV023', '24.044', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.045
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV014', '24.045', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV024', '24.045', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.046
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV015', '24.046', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV025', '24.046', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.047
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV016', '24.047', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV026', '24.047', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV036', '24.047', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.048
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV017', '24.048', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV027', '24.048', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.049
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV018', '24.049', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV028', '24.049', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.050
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV019', '24.050', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV029', '24.050', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV039', '24.050', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.051
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV005', '24.051', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV015', '24.051', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV025', '24.051', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.052
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV006', '24.052', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV016', '24.052', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.053
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV007', '24.053', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV017', '24.053', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV027', '24.053', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.054
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV008', '24.054', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV018', '24.054', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.055
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV009', '24.055', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV019', '24.055', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.056
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV010', '24.056', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV020', '24.056', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.057
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV011', '24.057', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV021', '24.057', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV031', '24.057', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.058
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV012', '24.058', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV022', '24.058', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.059
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV013', '24.059', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV023', '24.059', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.060
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV014', '24.060', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV024', '24.060', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV034', '24.060', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.061
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV010', '24.061', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV020', '24.061', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV030', '24.061', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.062
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV011', '24.062', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV021', '24.062', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.063
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV012', '24.063', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV022', '24.063', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV032', '24.063', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.064
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV013', '24.064', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV023', '24.064', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.065
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV014', '24.065', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV024', '24.065', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.066
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV015', '24.066', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV025', '24.066', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.067
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV016', '24.067', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV026', '24.067', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV036', '24.067', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.068
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV017', '24.068', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV027', '24.068', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.069
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV018', '24.069', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV028', '24.069', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.070
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV019', '24.070', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV029', '24.070', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV039', '24.070', N'Ống khói phân xưởng B', N'Khí thải'),

-- Tương tự cho các đơn hàng từ 24.071
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV031', '24.071', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV041', '24.071', N'Nhà máy KCN D', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV050', '24.071', N'Ống khói phân xưởng C', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.072
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV032', '24.072', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV042', '24.072', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.073
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV033', '24.073', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV043', '24.073', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV050', '24.073', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.074
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV034', '24.074', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV044', '24.074', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.075
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV035', '24.075', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV045', '24.075', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.076
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV036', '24.076', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV046', '24.076', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.077
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV037', '24.077', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV047', '24.077', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV050', '24.077', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.078
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV038', '24.078', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV048', '24.078', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.079
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV039', '24.079', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV049', '24.079', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.080
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV040', '24.080', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV050', '24.080', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV050', '24.080', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.081
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV001', '24.081', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV011', '24.081', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.082
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV002', '24.082', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV012', '24.082', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.083
(N'Đang xử lý mẫu', N'Không đạt yêu cầu', 'NV003', '24.083', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV013', '24.083', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV023', '24.083', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.084
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV004', '24.084', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đang xử lý mẫu', N'Không đạt yêu cầu', 'NV014', '24.084', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.085
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV005', '24.085', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV015', '24.085', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.086
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV006', '24.086', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV016', '24.086', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.087
(N'Đang xử lý mẫu', N'Không đạt yêu cầu', 'NV007', '24.087', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV017', '24.087', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.088
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV008', '24.088', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV018', '24.088', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV028', '24.088', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.089
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV009', '24.089', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đang xử lý mẫu', N'Không đạt yêu cầu', 'NV019', '24.089', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.090
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV010', '24.090', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV020', '24.090', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV030', '24.090', N'Nhà máy KCN A', N'Không khí xung quanh'),

(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV001', '24.091', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV011', '24.091', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.092
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV002', '24.092', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV012', '24.092', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.093
(N'Đang xử lý mẫu', N'Không đạt yêu cầu', 'NV003', '24.093', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV013', '24.093', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV023', '24.093', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.094
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV004', '24.094', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đang xử lý mẫu', N'Không đạt yêu cầu', 'NV014', '24.094', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.095
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV005', '24.095', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV015', '24.095', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.096
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV006', '24.096', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV016', '24.096', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.097
(N'Đang xử lý mẫu', N'Không đạt yêu cầu', 'NV007', '24.097', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV017', '24.097', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.098
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV008', '24.098', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV018', '24.098', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV028', '24.098', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.099
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV009', '24.099', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đang xử lý mẫu', N'Không đạt yêu cầu', 'NV019', '24.099', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.100
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV010', '24.100', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV020', '24.100', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV030', '24.100', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.101
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV001', '24.101', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV011', '24.101', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.102
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV020', '24.102', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV040', '24.102', N'Sông Đồng Nai', N'Nước mặt'),

-- Dữ liệu cho đơn hàng 24.103
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV021', '24.103', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV030', '24.103', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.104
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV015', '24.104', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đang xử lý mẫu', N'Không đạt yêu cầu', 'NV024', '24.104', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV010', '24.104', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.105
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV008', '24.105', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV019', '24.105', N'Nhà máy KCN A', N'Không khí xung quanh'),

(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV011', '24.106', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Không đạt yêu cầu', 'NV021', '24.106', N'Nhà máy KCN A', N'Không khí xung quanh'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV031', '24.106', N'Ống khói phân xưởng B', N'Khí thải'),

-- Dữ liệu cho đơn hàng 24.107
(N'Đang xử lý mẫu', N'Đạt yêu cầu', 'NV012', '24.107', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV022', '24.107', N'Nhà máy KCN A', N'Không khí xung quanh'),

-- Dữ liệu cho đơn hàng 24.108
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV013', '24.108', N'Ống khói phân xưởng B', N'Khí thải'),
(N'Đang xử lý mẫu', N'Không đạt yêu cầu', 'NV023', '24.108', N'Sông Đồng Nai', N'Nước mặt'),
(N'Đã hoàn thành', N'Đạt yêu cầu', 'NV033', '24.108', N'Nhà máy KCN A', N'Không khí xung quanh');





-- Dữ liệu cho các mẫu khí thải từ đơn hàng 24.001 đến 24.108
INSERT INTO KhiThai (CO, NhietDo, NO2, O2, Hg, PM, NH3, N_O, ApSuat, SO2, H2S, MaNV, MaDH, ViTriLayMau)
VALUES
-- Đơn hàng 24.001
(80000, 75, 200, 4.5, 0.2, 3.5, 2.0, 300, 150, 500, 3.2, 'NV015', '24.001', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.003
(60000, 65, 180, 4.2, 0.3, 4.0, 2.5, 350, 120, 450, 3.5, 'NV030', '24.003', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.004
(70000, 72, 250, 3.8, 0.1, 2.8, 1.8, 280, 140, 550, 2.7, 'NV045', '24.004', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.005
(75000, 70, 220, 4.1, 0.4, 3.2, 2.1, 310, 130, 520, 3.0, 'NV013', '24.005', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.007
(85000, 68, 240, 4.0, 0.5, 3.8, 2.3, 320, 160, 480, 3.4, 'NV028', '24.007', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.008
(82000, 74, 230, 3.9, 0.6, 3.0, 1.9, 290, 150, 510, 3.1, 'NV043', '24.008', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.009
(78000, 69, 210, 4.3, 0.2, 3.4, 2.2, 300, 140, 490, 3.3, 'NV006', '24.009', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.010
(88000, 73, 260, 3.7, 0.7, 2.9, 1.7, 270, 170, 530, 3.6, 'NV021', '24.010', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.011
(81000, 71, 240, 3.8, 0.4, 3.1, 1.8, 280, 145, 500, 3.2, 'NV015', '24.011', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.013
(76000, 66, 190, 4.4, 0.3, 4.2, 2.4, 360, 125, 460, 3.8, 'NV030', '24.013', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.014
(87000, 77, 270, 3.6, 0.8, 2.7, 1.6, 260, 175, 540, 3.7, 'NV045', '24.014', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.015
(83000, 70, 220, 4.0, 0.5, 3.3, 2.0, 300, 155, 500, 3.4, 'NV011', '24.015', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.017
(15000, 50, 200, 1.2, 0.3, 2.0, 1.1, 100, 150, 800, 0.8, 'NV026', '24.017', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.018
(30000, 70, 350, 1.5, 0.2, 1.8, 0.9, 200, 120, 600, 1.0, 'NV041', '24.018', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.019
(5000, 40, 100, 0.8, 0.1, 0.5, 0.5, 50, 90, 300, 0.5, 'NV007', '24.019', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.020
(45000, 60, 250, 2.0, 0.4, 3.0, 1.4, 300, 180, 900, 1.5, 'NV022', '24.020', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.021
(25000, 55, 150, 1.0, 0.3, 2.5, 1.2, 150, 100, 500, 0.7, 'NV014', '24.021', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.023
(10000, 45, 120, 0.9, 0.2, 1.0, 0.6, 75, 80, 400, 0.6, 'NV031', '24.023', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.024
(35000, 65, 300, 1.8, 0.5, 4.0, 1.6, 250, 170, 800, 1.8, 'NV045', '24.024', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.025
(20000, 50, 180, 1.1, 0.4, 2.8, 1.3, 120, 130, 700, 1.2, 'NV013', '24.025', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.027
(1500, 20, 50, 0.5, 0.05, 0.2, 0.2, 20, 30, 100, 0.3, 'NV032', '24.027', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.028
(60000, 75, 400, 2.5, 0.6, 4.5, 1.9, 350, 190, 950, 2.0, 'NV001', '24.028', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.029
(30000, 60, 240, 1.6, 0.4, 2.9, 1.3, 220, 150, 750, 1.4, 'NV015', '24.029', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.030
(50000, 70, 320, 2.2, 0.5, 3.8, 1.7, 280, 160, 850, 1.7, 'NV030', '24.030', N'Ống khói phân xưởng B'),
-- Dữ liệu cho đơn hàng 24.031
(120.5, 45.2, 150.7, 2.3, 0.01, 0.5, 0.02, 300.1, 101.2, 400.5, 1.2, 'NV034', '24.031', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.033
(98.4, 60.3, 220.8, 3.1, 0.03, 0.8, 0.05, 200.0, 105.0, 380.0, 0.9, 'NV021', '24.033', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.034
(102.1, 50.7, 180.3, 2.5, 0.02, 0.6, 0.03, 350.2, 100.8, 450.2, 1.1, 'NV008', '24.034', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.035
(87.9, 70.4, 300.9, 4.2, 0.05, 0.7, 0.04, 400.6, 110.4, 500.8, 1.5, 'NV005', '24.035', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.037
(150.3, 55.6, 250.7, 1.9, 0.01, 0.3, 0.02, 310.5, 95.2, 420.3, 0.7, 'NV029', '24.037', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.038
(135.8, 48.9, 270.1, 2.8, 0.04, 0.9, 0.06, 290.0, 100.0, 400.0, 1.0, 'NV013', '24.038', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.039
(110.0, 65.5, 240.4, 3.2, 0.02, 0.6, 0.03, 360.7, 102.3, 380.2, 0.8, 'NV033', '24.039', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.040
(125.6, 58.2, 260.3, 2.6, 0.03, 0.4, 0.02, 300.5, 100.5, 450.0, 1.3, 'NV020', '24.040', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.041
(90.8, 49.4, 190.2, 2.7, 0.01, 0.2, 0.01, 250.4, 95.0, 350.1, 0.5, 'NV030', '24.041', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.043
(105.3, 52.7, 210.8, 3.0, 0.02, 0.5, 0.04, 320.0, 101.0, 400.5, 1.2, 'NV012', '24.043', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.044
(115.7, 56.2, 230.9, 2.4, 0.04, 0.8, 0.05, 330.7, 97.5, 370.8, 1.0, 'NV013', '24.044', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.045
(99.5, 61.3, 245.3, 3.3, 0.03, 0.7, 0.03, 290.8, 102.5, 390.4, 1.1, 'NV024', '24.045', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.047
(130.2, 59.5, 270.5, 2.9, 0.02, 0.6, 0.05, 340.0, 101.8, 420.6, 1.4, 'NV016', '24.047', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.048
(120.9, 46.7, 280.1, 2.2, 0.01, 0.4, 0.02, 300.3, 100.7, 450.2, 0.9, 'NV017', '24.048', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.049
(140.4, 54.8, 230.0, 1.8, 0.01, 0.5, 0.03, 310.6, 98.2, 410.7, 1.0, 'NV028', '24.049', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.050
(128.6, 60.0, 250.3, 3.5, 0.04, 0.9, 0.05, 380.8, 102.0, 480.6, 1.3, 'NV039', '24.050', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.051
(85000, 65, 300, 2.5, 0.1, 3, 0.2, 450, 150, 800, 0.5, 'NV025', '24.051', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.053
(40000, 70, 250, 3.1, 0.2, 2.8, 0.3, 200, 120, 600, 0.4, 'NV007', '24.053', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.054
(30000, 50, 220, 1.9, 0.15, 2.2, 0.1, 310, 90, 500, 0.3, 'NV008', '24.054', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.055
(75000, 75, 400, 2.8, 0.25, 3.5, 0.5, 480, 180, 900, 0.6, 'NV019', '24.055', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.057
(60000, 60, 310, 3.0, 0.18, 3.0, 0.4, 410, 130, 700, 0.45, 'NV011', '24.057', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.058
(50000, 25, 150, 4.5, 0.1, 2.5, 1.8, 200, 100, 400, 2.8, 'NV012', '24.058', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.059
(50000, 55, 280, 2.3, 0.12, 2.5, 0.3, 360, 110, 650, 0.35, 'NV023', '24.059', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.060
(68000, 65, 320, 3.2, 0.22, 3.2, 0.6, 420, 140, 750, 0.5, 'NV034', '24.060', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.061
(52000, 58, 290, 2.6, 0.14, 2.7, 0.35, 370, 115, 670, 0.4, 'NV030', '24.061', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.063
(70000, 72, 350, 3.4, 0.24, 3.4, 0.55, 460, 160, 800, 0.55, 'NV012', '24.063', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.064
(45000, 52, 240, 2.0, 0.1, 2.4, 0.25, 300, 100, 550, 0.3, 'NV013', '24.064', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.065
(78000, 78, 430, 2.9, 0.28, 3.6, 0.65, 490, 190, 950, 0.7, 'NV024', '24.065', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.067
(62000, 62, 330, 2.8, 0.2, 3.1, 0.45, 400, 140, 720, 0.48, 'NV016', '24.067', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.068
(48000, 54, 260, 2.2, 0.13, 2.6, 0.2, 340, 105, 600, 0.32, 'NV017', '24.068', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.069
(82000, 74, 390, 3.3, 0.26, 3.8, 0.7, 470, 170, 900, 0.65, 'NV028', '24.069', N'Ống khói phân xưởng B'),

-- Đơn hàng 24.070
(59000, 66, 310, 3.1, 0.21, 3.0, 0.5, 420, 150, 770, 0.5, 'NV039', '24.070', N'Ống khói phân xưởng B'),
-- Dữ liệu cho đơn hàng 24.071
(50000, 60, 200, 2.5, 0.01, 3.0, 0.5, 300, 100, 500, 0.8, 'NV050', '24.071', N'Ống khói phân xưởng C'),

-- Dữ liệu cho đơn hàng 24.073
(30000, 45, 150, 3.0, 0.02, 2.5, 0.4, 200, 120, 400, 0.6, 'NV033', '24.073', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.074
(40000, 55, 250, 1.8, 0.03, 3.2, 0.6, 350, 150, 600, 1.2, 'NV034', '24.074', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.075
(25000, 40, 100, 2.2, 0.02, 2.0, 0.3, 180, 90, 350, 0.4, 'NV045', '24.075', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.077
(60000, 70, 300, 2.8, 0.04, 3.5, 0.7, 400, 180, 700, 1.0, 'NV037', '24.077', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.078
(35000, 50, 180, 3.5, 0.01, 2.8, 0.5, 250, 130, 450, 0.5, 'NV038', '24.078', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.079
(45000, 65, 220, 3.0, 0.03, 3.1, 0.6, 280, 160, 550, 1.1, 'NV049', '24.079', N'Ống khói phân xưởng B'),

(40000, 60, 200, 2.5, 0.03, 3.2, 0.7, 300, 120, 500, 1.0, 'NV050', '24.080', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.082
(48000, 75, 250, 2.7, 0.05, 4.0, 0.9, 350, 190, 650, 1.3, 'NV012', '24.082', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.083
(52000, 68, 280, 3.4, 0.02, 3.8, 0.8, 360, 170, 700, 1.0, 'NV023', '24.083', N'Ống khói phân xưởng B'),

-- Dữ liệu cho đơn hàng 24.085
(30000, 50, 200, 2.9, 0.01, 2.7, 0.4, 240, 140, 500, 0.7, 'NV005', '24.085', N'Ống khói phân xưởng B'),
(25000, 70, 350, 3.0, 0.5, 4.2, 1.2, 400, 150, 800, 2.1, 'NV007', '24.087', N'Ống khói phân xưởng B'),
(50000, 65, 300, 2.8, 0.3, 3.5, 0.8, 350, 120, 600, 1.5, 'NV018', '24.088', N'Ống khói phân xưởng B'),
(40000, 55, 250, 2.0, 0.4, 2.9, 1.0, 300, 100, 700, 2.3, 'NV010', '24.090', N'Ống khói phân xưởng B'),
(35000, 60, 280, 2.5, 0.6, 4.0, 0.9, 450, 110, 900, 3.0, 'NV012', '24.092', N'Ống khói phân xưởng B'),
(45000, 75, 320, 3.5, 0.2, 3.8, 1.3, 420, 130, 850, 2.7, 'NV023', '24.093', N'Ống khói phân xưởng B'),
(30000, 50, 210, 2.3, 0.7, 2.5, 0.6, 340, 115, 750, 1.8, 'NV005', '24.095', N'Ống khói phân xưởng B'),
(47000, 68, 310, 3.2, 0.4, 3.1, 1.0, 400, 140, 950, 2.5, 'NV007', '24.097', N'Ống khói phân xưởng B'),
(28000, 58, 290, 2.1, 0.3, 3.0, 0.8, 370, 120, 880, 2.2, 'NV018', '24.098', N'Ống khói phân xưởng B'),
(39000, 62, 270, 2.7, 0.5, 3.6, 1.4, 390, 125, 920, 2.8, 'NV010', '24.100', N'Ống khói phân xưởng B'),
(42000, 70, 300, 2.8, 0.4, 3.2, 1.0, 400, 150, 850, 3.1, 'NV021', '24.103', N'Ống khói phân xưởng B'),
(50000, 75, 280, 3.0, 0.5, 4.0, 1.2, 450, 180, 950, 2.5, 'NV010', '24.104', N'Ống khói phân xưởng B'),
(35000, 65, 290, 3.2, 0.3, 3.5, 0.9, 420, 160, 900, 3.0, 'NV031', '24.106', N'Ống khói phân xưởng B'),
(38000, 60, 270, 2.7, 0.6, 3.0, 0.8, 350, 140, 820, 2.8, 'NV013', '24.108', N'Ống khói phân xưởng B');





INSERT INTO ChiTieuKhiThai (CO, NhietDo, NO2, O2, Hg, PM, NH3, N_O, ApSuat, SO2, H2S, MaNV, MaDH, ViTriLayMau)
VALUES
-- Đơn hàng 24.001
(75000, 60, 150, 3.8, 0.3, 4.5, 2.8, 200, 120, 800, 3.0, 'NV015', '24.001', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.003
(55000, 55, 170, 2.5, 0.2, 3.7, 2.1, 180, 110, 780, 2.9, 'NV030', '24.003', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.004
(67000, 50, 240, 3.2, 0.1, 2.5, 1.5, 270, 105, 820, 2.5, 'NV045', '24.004', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.005
(72000, 58, 210, 3.5, 0.4, 3.0, 1.8, 220, 130, 750, 2.7, 'NV013', '24.005', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.007
(80000, 65, 230, 4.0, 0.5, 3.9, 2.0, 300, 140, 770, 3.3, 'NV028', '24.007', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.008
(78000, 70, 190, 4.2, 0.6, 4.2, 2.5, 250, 115, 730, 3.6, 'NV043', '24.008', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.009
(73000, 45, 200, 3.9, 0.2, 3.2, 2.4, 210, 100, 680, 2.8, 'NV006', '24.009', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.010
(85000, 75, 260, 3.7, 0.7, 4.1, 1.9, 290, 130, 790, 3.7, 'NV021', '24.010', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.011
(80000, 72, 250, 3.6, 0.4, 3.5, 1.7, 230, 120, 710, 2.9, 'NV015', '24.011', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.013
(70000, 68, 180, 3.4, 0.3, 3.6, 2.3, 270, 115, 720, 3.4, 'NV030', '24.013', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.014
(87000, 78, 270, 4.0, 0.8, 3.8, 2.7, 250, 150, 860, 4.0, 'NV045', '24.014', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.015
(82000, 62, 220, 3.9, 0.5, 3.0, 2.0, 230, 140, 740, 3.2, 'NV011', '24.015', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.017
(13000, 48, 210, 2.0, 0.3, 2.5, 1.3, 90, 160, 650, 1.1, 'NV026', '24.017', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.018
(28000, 72, 340, 1.7, 0.2, 2.1, 1.0, 190, 130, 580, 1.2, 'NV041', '24.018', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.019
(4500, 38, 120, 1.0, 0.1, 0.8, 0.7, 40, 70, 200, 0.4, 'NV007', '24.019', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.020
(43000, 62, 240, 2.5, 0.4, 3.3, 1.6, 260, 180, 700, 1.8, 'NV022', '24.020', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.021
(24000, 52, 140, 1.3, 0.3, 2.8, 1.5, 140, 80, 520, 1.0, 'NV014', '24.021', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.023
(9500, 43, 110, 0.8, 0.2, 1.5, 0.9, 60, 60, 400, 0.6, 'NV031', '24.023', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.024
(34000, 64, 310, 2.0, 0.5, 3.9, 1.8, 200, 170, 780, 2.0, 'NV045', '24.024', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.025
(19000, 48, 160, 1.1, 0.4, 2.6, 1.1, 110, 100, 650, 1.0, 'NV013', '24.025', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.027
(1400, 18, 40, 0.4, 0.04, 0.3, 0.3, 18, 25, 90, 0.2, 'NV032', '24.027', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.028
(57000, 72, 390, 2.4, 0.6, 4.3, 1.7, 320, 190, 900, 1.9, 'NV001', '24.028', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.029
(28000, 56, 230, 1.9, 0.4, 3.2, 1.2, 210, 140, 720, 1.5, 'NV015', '24.029', N'Ống khói phân xưởng B'),
-- Đơn hàng 24.030
(47000, 66, 300, 2.1, 0.5, 3.7, 1.4, 260, 160, 800, 1.6, 'NV030', '24.030', N'Ống khói phân xưởng B'),
(125.5, 50.2, 160.7, 3.0, 0.02, 0.7, 0.03, 310.1, 90.5, 420.5, 1.3, 'NV034', '24.031', N'Ống khói phân xưởng B'),
(105.4, 65.0, 230.5, 2.8, 0.04, 1.0, 0.04, 205.0, 98.0, 390.0, 0.8, 'NV021', '24.033', N'Ống khói phân xưởng B'),
(110.0, 48.0, 190.3, 2.0, 0.03, 0.8, 0.05, 340.0, 100.0, 460.2, 1.2, 'NV008', '24.034', N'Ống khói phân xưởng B'),
(90.0, 72.0, 310.5, 4.0, 0.06, 0.9, 0.04, 420.0, 105.0, 510.5, 1.6, 'NV005', '24.035', N'Ống khói phân xưởng B'),
(160.5, 58.5, 260.7, 2.5, 0.02, 0.6, 0.01, 320.5, 96.0, 430.0, 0.6, 'NV029', '24.037', N'Ống khói phân xưởng B'),
(140.0, 55.0, 280.0, 3.0, 0.05, 1.2, 0.08, 300.5, 102.0, 410.0, 1.0, 'NV013', '24.038', N'Ống khói phân xưởng B'),
(115.0, 70.0, 250.0, 2.5, 0.03, 0.7, 0.04, 370.0, 100.0, 385.0, 0.9, 'NV033', '24.039', N'Ống khói phân xưởng B'),
(130.0, 60.0, 270.0, 3.0, 0.02, 0.6, 0.02, 310.0, 101.0, 455.0, 1.4, 'NV020', '24.040', N'Ống khói phân xưởng B'),
(95.0, 48.0, 200.0, 2.6, 0.01, 0.3, 0.01, 255.0, 92.0, 360.0, 0.6, 'NV030', '24.041', N'Ống khói phân xưởng B'),
(115.0, 55.0, 220.0, 3.2, 0.02, 0.5, 0.06, 330.0, 100.5, 410.0, 1.3, 'NV012', '24.043', N'Ống khói phân xưởng B'),
(120.0, 57.0, 240.0, 2.3, 0.03, 1.0, 0.07, 340.0, 98.0, 380.0, 1.1, 'NV013', '24.044', N'Ống khói phân xưởng B'),
(100.0, 62.0, 250.0, 3.0, 0.02, 0.8, 0.05, 295.0, 102.0, 395.0, 1.2, 'NV024', '24.045', N'Ống khói phân xưởng B'),
(135.0, 60.0, 280.0, 3.2, 0.03, 0.7, 0.06, 345.0, 100.0, 430.0, 1.5, 'NV016', '24.047', N'Ống khói phân xưởng B'),
(125.0, 47.0, 290.0, 2.4, 0.01, 0.4, 0.03, 305.0, 101.0, 460.0, 1.0, 'NV017', '24.048', N'Ống khói phân xưởng B'),
(145.0, 56.0, 240.0, 2.0, 0.01, 0.5, 0.02, 315.0, 99.0, 420.0, 1.2, 'NV028', '24.049', N'Ống khói phân xưởng B'),
(130.0, 61.0, 260.0, 3.8, 0.05, 1.0, 0.08, 385.0, 103.0, 485.0, 1.4, 'NV039', '24.050', N'Ống khói phân xưởng B'),
(85000, 65, 300, 2.5, 0.1, 3, 0.2, 450, 150, 800, 0.5, 'NV025', '24.051', N'Ống khói phân xưởng B'),
(40000, 70, 250, 3.1, 0.2, 2.8, 0.3, 200, 120, 600, 0.4, 'NV007', '24.053', N'Ống khói phân xưởng B'),
(30000, 50, 220, 1.9, 0.15, 2.2, 0.1, 310, 90, 500, 0.3, 'NV008', '24.054', N'Ống khói phân xưởng B'),
(75000, 75, 400, 2.8, 0.25, 3.5, 0.5, 480, 180, 900, 0.6, 'NV019', '24.055', N'Ống khói phân xưởng B'),
(60000, 60, 310, 3.0, 0.18, 3.0, 0.4, 410, 130, 700, 0.45, 'NV011', '24.057', N'Ống khói phân xưởng B'),
(50000, 25, 150, 4.5, 0.1, 2.5, 1.8, 200, 100, 400, 2.8, 'NV012', '24.058', N'Ống khói phân xưởng B'),
(50000, 55, 280, 2.3, 0.12, 2.5, 0.3, 360, 110, 650, 0.35, 'NV023', '24.059', N'Ống khói phân xưởng B'),
(68000, 65, 320, 3.2, 0.22, 3.2, 0.6, 420, 140, 750, 0.5, 'NV034', '24.060', N'Ống khói phân xưởng B'),
(52000, 58, 290, 2.6, 0.14, 2.7, 0.35, 370, 115, 670, 0.4, 'NV030', '24.061', N'Ống khói phân xưởng B'),
(70000, 72, 350, 3.4, 0.24, 3.4, 0.55, 460, 160, 800, 0.55, 'NV012', '24.063', N'Ống khói phân xưởng B'),
(45000, 52, 240, 2.0, 0.1, 2.4, 0.25, 300, 100, 550, 0.3, 'NV013', '24.064', N'Ống khói phân xưởng B'),
(78000, 78, 430, 2.9, 0.28, 3.6, 0.65, 490, 190, 950, 0.7, 'NV024', '24.065', N'Ống khói phân xưởng B'),
(62000, 62, 330, 2.8, 0.2, 3.1, 0.45, 400, 140, 720, 0.48, 'NV016', '24.067', N'Ống khói phân xưởng B'),
(48000, 54, 260, 2.2, 0.13, 2.6, 0.2, 340, 105, 600, 0.32, 'NV017', '24.068', N'Ống khói phân xưởng B'),
(82000, 74, 390, 3.3, 0.26, 3.8, 0.7, 470, 170, 900, 0.65, 'NV028', '24.069', N'Ống khói phân xưởng B'),
(59000, 66, 310, 3.1, 0.21, 3.0, 0.5, 420, 150, 770, 0.5, 'NV039', '24.070', N'Ống khói phân xưởng B'),
(50000, 60, 200, 2.5, 0.01, 3.0, 0.5, 300, 100, 500, 0.8, 'NV050', '24.071', N'Ống khói phân xưởng C'),
(30000, 45, 150, 3.0, 0.02, 2.5, 0.4, 200, 120, 400, 0.6, 'NV033', '24.073', N'Ống khói phân xưởng B'),
(40000, 55, 250, 1.8, 0.03, 3.2, 0.6, 350, 150, 600, 1.2, 'NV034', '24.074', N'Ống khói phân xưởng B'),
(25000, 40, 100, 2.2, 0.02, 2.0, 0.3, 180, 90, 350, 0.4, 'NV045', '24.075', N'Ống khói phân xưởng B'),
(80000, 75, 450, 3.5, 0.05, 4.0, 1.0, 400, 180, 950, 1.2, 'NV037', '24.077', N'Ống khói phân xưởng B'),
(60000, 65, 300, 2.8, 0.04, 3.0, 0.8, 350, 160, 750, 0.9, 'NV038', '24.078', N'Ống khói phân xưởng B'),
(50000, 70, 200, 3.0, 0.03, 3.5, 0.6, 250, 140, 550, 0.8, 'NV049', '24.079', N'Ống khói phân xưởng B'),
(75000, 55, 350, 3.2, 0.02, 4.5, 1.2, 480, 190, 850, 1.5, 'NV050', '24.080', N'Ống khói phân xưởng B'),
(65000, 70, 400, 2.9, 0.03, 3.7, 0.7, 400, 170, 800, 1.0, 'NV012', '24.082', N'Ống khói phân xưởng B'),
(48000, 62, 320, 2.5, 0.06, 2.8, 1.1, 330, 150, 700, 0.6, 'NV023', '24.083', N'Ống khói phân xưởng B'),
(30000, 50, 200, 2.9, 0.01, 2.7, 0.4, 240, 140, 500, 0.7, 'NV005', '24.085', N'Ống khói phân xưởng B'),
(25000, 70, 350, 3.0, 0.5, 4.2, 1.2, 400, 150, 800, 2.1, 'NV007', '24.087', N'Ống khói phân xưởng B'),
(50000, 65, 300, 2.8, 0.3, 3.5, 0.8, 350, 120, 600, 1.5, 'NV018', '24.088', N'Ống khói phân xưởng B'),
(40000, 55, 250, 2.0, 0.4, 2.9, 1.0, 300, 100, 700, 2.3, 'NV010', '24.090', N'Ống khói phân xưởng B'),
(35000, 60, 280, 2.5, 0.6, 4.0, 0.9, 450, 110, 900, 3.0, 'NV012', '24.092', N'Ống khói phân xưởng B'),
(45000, 75, 320, 3.5, 0.2, 3.8, 1.3, 420, 130, 850, 2.7, 'NV023', '24.093', N'Ống khói phân xưởng B'),
(30000, 50, 210, 2.3, 0.7, 2.5, 0.6, 340, 115, 750, 1.8, 'NV005', '24.095', N'Ống khói phân xưởng B'),
(47000, 68, 310, 3.2, 0.4, 3.1, 1.0, 400, 140, 950, 2.5, 'NV007', '24.097', N'Ống khói phân xưởng B'),
(28000, 58, 290, 2.1, 0.3, 3.0, 0.8, 370, 120, 880, 2.2, 'NV018', '24.098', N'Ống khói phân xưởng B'),
(39000, 62, 270, 2.7, 0.5, 3.6, 1.4, 390, 125, 920, 2.8, 'NV010', '24.100', N'Ống khói phân xưởng B'),
(42000, 70, 300, 2.8, 0.4, 3.2, 1.0, 400, 150, 850, 3.1, 'NV021', '24.103', N'Ống khói phân xưởng B'),
(50000, 75, 280, 3.0, 0.5, 4.0, 1.2, 450, 180, 950, 2.5, 'NV010', '24.104', N'Ống khói phân xưởng B'),
(35000, 65, 290, 3.2, 0.3, 3.5, 0.9, 420, 160, 900, 3.0, 'NV031', '24.106', N'Ống khói phân xưởng B'),
(38000, 60, 270, 2.7, 0.6, 3.0, 0.8, 350, 140, 820, 2.8, 'NV013', '24.108', N'Ống khói phân xưởng B');





-- Dữ liệu cho bảng KhongKhi từ các mẫu khí thải loại "Không khí xung quanh"
INSERT INTO KhongKhi (CO, SO2, O3, PM10, PM2dot5, NhietDo, NO2, MaNV, MaDH, ViTriLayMau)
VALUES
-- Đơn hàng 24.001
(1200.5, 50.3, 100.2, 45.0, 25.7, 32.5, 200.4, 'NV010', '24.001', N'Nhà máy KCN A'),

-- Đơn hàng 24.002
(980.3, 40.1, 95.6, 50.8, 30.4, 28.9, 190.7, 'NV025', '24.002', N'Nhà máy KCN A'),

-- Đơn hàng 24.003
(1500.8, 60.7, 120.9, 60.5, 35.0, 30.3, 250.1, 'NV040', '24.003', N'Nhà máy KCN A'),

-- Đơn hàng 24.005
(1400.0, 70.5, 110.3, 58.7, 28.5, 35.0, 220.3, 'NV008', '24.005', N'Nhà máy KCN A'),

-- Đơn hàng 24.006
(1100.7, 50.2, 90.5, 48.0, 22.3, 31.5, 180.6, 'NV023', '24.006', N'Nhà máy KCN A'),

-- Đơn hàng 24.007
(1250.6, 55.9, 105.7, 55.4, 27.2, 33.8, 210.5, 'NV038', '24.007', N'Nhà máy KCN A'),

-- Đơn hàng 24.009
(1300.3, 45.0, 100.8, 50.1, 26.5, 34.0, 200.9, 'NV001', '24.009', N'Nhà máy KCN A'),

-- Đơn hàng 24.010
(1150.8, 60.3, 92.5, 47.2, 24.7, 30.7, 195.4, 'NV016', '24.010', N'Nhà máy KCN A'),

-- Đơn hàng 24.011
(1220.5, 65.0, 110.0, 52.3, 29.8, 36.4, 205.3, 'NV010', '24.011', N'Nhà máy KCN A'),

-- Đơn hàng 24.012
(1080.6, 55.4, 98.7, 49.5, 26.1, 32.9, 180.8, 'NV025', '24.012', N'Nhà máy KCN A'),

-- Đơn hàng 24.013
(1400.0, 70.2, 115.6, 60.8, 31.4, 38.5, 230.9, 'NV040', '24.013', N'Nhà máy KCN A'),

-- Đơn hàng 24.015
(1350.9, 58.5, 105.3, 55.7, 28.2, 35.6, 215.0, 'NV006', '24.015', N'Nhà máy KCN A'),
-- Đơn hàng 24.016
(520.5, 25.0, 72.8, 45.3, 18.6, 27.0, 60.3, 'NV021', '24.016', N'Nhà máy KCN A'),

-- Đơn hàng 24.017
(890.3, 35.6, 95.7, 38.5, 24.1, 29.5, 120.7, 'NV036', '24.017', N'Nhà máy KCN A'),

-- Đơn hàng 24.019
(680.1, 45.0, 80.2, 50.0, 30.0, 26.3, 100.5, 'NV002', '24.019', N'Nhà máy KCN A'),

-- Đơn hàng 24.020
(780.0, 50.2, 110.5, 42.0, 28.7, 25.0, 150.9, 'NV017', '24.020', N'Nhà máy KCN A'),

-- Đơn hàng 24.021
(910.4, 60.1, 85.3, 49.5, 31.2, 30.0, 180.4, 'NV009', '24.021', N'Nhà máy KCN A'),

-- Đơn hàng 24.022
(620.7, 40.0, 72.0, 48.6, 26.5, 22.5, 95.3, 'NV024', '24.022', N'Nhà máy KCN A'),

-- Đơn hàng 24.023
(850.9, 55.5, 88.2, 41.3, 29.1, 28.7, 110.7, 'NV041', '24.023', N'Nhà máy KCN A'),

(1200.5, 60.3, 80.0, 150.5, 50.2, 30.0, 200.0, 'NV008', '24.025', N'Nhà máy KCN A'), -- Dữ liệu mẫu 1

-- Đơn hàng 24.026
(730.0, 42.2, 90.1, 40.0, 27.0, 23.5, 105.2, 'NV027', '24.026', N'Nhà máy KCN A'),

-- Đơn hàng 24.027
(910.6, 65.3, 112.4, 46.7, 32.5, 31.5, 130.9, 'NV044', '24.027', N'Nhà máy KCN A'),

-- Đơn hàng 24.029
(640.3, 35.0, 95.8, 43.0, 25.8, 24.0, 89.7, 'NV010', '24.029', N'Nhà máy KCN A'),

-- Đơn hàng 24.030
(880.1, 55.0, 102.5, 45.2, 30.0, 29.8, 122.6, 'NV026', '24.030', N'Nhà máy KCN A'),
-- Đơn hàng 24.031
(20000, 150, 200, 50, 30, 25, 100, 'NV023', '24.031', N'Nhà máy KCN A'),
-- Đơn hàng 24.032
(18000, 120, 180, 40, 28, 22, 90, 'NV017', '24.032', N'Nhà máy KCN A'),
-- Đơn hàng 24.033
(22000, 160, 210, 60, 32, 28, 110, 'NV040', '24.033', N'Nhà máy KCN A'),
-- Đơn hàng 24.035
(19500, 140, 190, 55, 31, 27, 105, 'NV027', '24.035', N'Nhà máy KCN A'),
-- Đơn hàng 24.036
(17000, 100, 170, 45, 25, 24, 85, 'NV009', '24.036', N'Nhà máy KCN A'),
-- Đơn hàng 24.037
(21000, 155, 205, 65, 35, 30, 115, 'NV037', '24.037', N'Nhà máy KCN A'),
-- Đơn hàng 24.039
(16000, 90, 160, 35, 20, 20, 70, 'NV001', '24.039', N'Nhà máy KCN A'),
-- Đơn hàng 24.040
(25000, 170, 230, 70, 40, 32, 120, 'NV018', '24.040', N'Nhà máy KCN A'),
-- Đơn hàng 24.041
(19000, 130, 190, 50, 30, 26, 100, 'NV020', '24.041', N'Nhà máy KCN A'),
-- Đơn hàng 24.042
(17500, 110, 175, 45, 25, 23, 80, 'NV021', '24.042', N'Nhà máy KCN A'),
-- Đơn hàng 24.043
(20000, 150, 200, 55, 30, 27, 90, 'NV032', '24.043', N'Nhà máy KCN A'),
-- Đơn hàng 24.045
(18500, 125, 185, 50, 28, 25, 95, 'NV014', '24.045', N'Nhà máy KCN A'),
-- Đơn hàng 24.046
(22000, 160, 220, 65, 35, 30, 110, 'NV025', '24.046', N'Nhà máy KCN A'),
-- Đơn hàng 24.047
(20000, 140, 200, 60, 32, 28, 100, 'NV036', '24.047', N'Nhà máy KCN A'),
-- Đơn hàng 24.049
(19000, 130, 190, 50, 30, 26, 90, 'NV018', '24.049', N'Nhà máy KCN A'),
-- Đơn hàng 24.050
(21000, 145, 210, 60, 35, 29, 105, 'NV029', '24.050', N'Nhà máy KCN A'),
-- Dữ liệu cho đơn hàng 24.051
(4500.5, 120.4, 150.3, 55.1, 35.7, 28.4, 200.2, 'NV015', '24.051', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.052
(3000.2, 80.7, 100.6, 40.3, 25.4, 25.0, 180.5, 'NV016', '24.052', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.053
(2800.9, 90.1, 110.2, 45.0, 30.3, 27.5, 190.6, 'NV027', '24.053', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.055
(5000.7, 130.5, 160.7, 60.8, 40.2, 29.0, 210.3, 'NV009', '24.055', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.056
(3200.1, 85.6, 115.4, 42.5, 28.6, 26.4, 185.7, 'NV020', '24.056', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.057
(4700.3, 125.8, 155.2, 58.6, 38.4, 28.8, 205.9, 'NV031', '24.057', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.059
(3500.5, 95.2, 120.3, 50.1, 32.7, 27.0, 195.4, 'NV013', '24.059', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.060
(4000.4, 110.0, 140.1, 53.2, 36.3, 28.2, 200.8, 'NV024', '24.060', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.061
(4500.6, 115.4, 145.6, 55.0, 37.2, 28.5, 205.1, 'NV020', '24.061', N'Nhà máy KCN A'),

(1400.0, 75.8, 100.2, 180.0, 60.5, 32.5, 250.0, 'NV021', '24.062', N'Nhà máy KCN A'), -- Dữ liệu mẫu 2

-- Dữ liệu cho đơn hàng 24.063
(3000.8, 90.3, 112.5, 43.6, 30.5, 26.8, 185.9, 'NV032', '24.063', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.065
(4800.2, 120.6, 150.8, 58.2, 38.0, 29.5, 210.6, 'NV014', '24.065', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.066
(3100.7, 92.5, 117.9, 45.7, 31.6, 27.3, 190.7, 'NV025', '24.066', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.067
(3600.9, 100.3, 125.4, 47.8, 33.4, 27.9, 195.5, 'NV036', '24.067', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.069
(4200.3, 105.8, 135.1, 51.2, 35.7, 28.1, 200.2, 'NV018', '24.069', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.070
(4900.5, 130.0, 160.2, 60.0, 40.0, 30.0, 220.4, 'NV029', '24.070', N'Nhà máy KCN A'),
(1200.5, 100.0, 200.5, 50.0, 25.0, 30.0, 250.0, 'NV041', '24.071', N'Nhà máy KCN D'),
(850.0, 90.0, 180.0, 45.0, 20.0, 25.0, 210.0, 'NV042', '24.072', N'Nhà máy KCN A'),
(700.0, 80.0, 150.0, 40.0, 18.0, 22.0, 180.0, 'NV050', '24.073', N'Nhà máy KCN A'), 
(950.0, 120.0, 190.0, 48.0, 22.0, 28.0, 220.0, 'NV035', '24.075', N'Nhà máy KCN A'),
(800.0, 110.0, 160.0, 42.0, 19.0, 24.0, 200.0, 'NV046', '24.076', N'Nhà máy KCN A'),
(880.0, 100.0, 175.0, 43.0, 20.5, 26.5, 210.0, 'NV050', '24.077', N'Nhà máy KCN A'),

(940.0, 115.0, 185.0, 46.0, 21.5, 29.0, 230.0, 'NV039', '24.079', N'Nhà máy KCN A'),

(990.0, 125.0, 195.0, 47.5, 22.5, 30.5, 240.0, 'NV050', '24.080', N'Nhà máy KCN A'),

(910.0, 105.0, 170.0, 44.0, 20.0, 27.0, 220.0, 'NV011', '24.081', N'Nhà máy KCN A'),

(870.0, 95.0, 165.0, 41.5, 18.5, 23.5, 190.0, 'NV003', '24.083', N'Nhà máy KCN A'),

(890.0, 98.0, 168.0, 42.0, 19.0, 24.0, 200.0, 'NV014', '24.084', N'Nhà máy KCN A'),

(900.0, 55.0, 70.5, 140.0, 45.5, 28.0, 180.0, 'NV006', '24.086', N'Nhà máy KCN A'), -- Dữ liệu mẫu 3
(920.0, 110.0, 175.0, 44.5, 20.5, 28.5, 220.0, 'NV008', '24.088', N'Nhà máy KCN A'),

(1600.2, 80.7, 110.3, 200.0, 70.0, 35.0, 300.0, 'NV019', '24.089', N'Nhà máy KCN A'), -- Dữ liệu mẫu 4
(940.0, 115.0, 180.0, 45.0, 21.0, 29.0, 230.0, 'NV030', '24.090', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.091
(5000, 300, 120, 80, 35, 25, 50, 'NV011', '24.091', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.093
(4500, 200, 100, 90, 45, 28, 70, 'NV003', '24.093', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.094
(6000, 400, 150, 120, 50, 30, 90, 'NV014', '24.094', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.096
(5500, 350, 110, 100, 40, 26, 60, 'NV006', '24.096', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.098
(7000, 450, 130, 85, 38, 27, 80, 'NV008', '24.098', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.099
(5000, 300, 140, 75, 32, 24, 55, 'NV019', '24.099', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.100
(4800, 280, 125, 95, 36, 29, 65, 'NV030', '24.100', N'Nhà máy KCN A'),

(800.0, 50.2, 65.0, 130.0, 40.0, 27.0, 150.0, 'NV011', '24.101', N'Nhà máy KCN A'), -- Dữ liệu mẫu 5
(1000.0, 60.0, 75.5, 145.0, 48.0, 29.5, 170.0, 'NV020', '24.102', N'Nhà máy KCN A'), -- Dữ liệu mẫu 6

-- Dữ liệu cho đơn hàng 24.103
(5500, 400, 145, 110, 50, 31, 85, 'NV030', '24.103', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.104
(6000, 350, 135, 100, 48, 28, 75, 'NV024', '24.104', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.105
(5200, 310, 115, 90, 39, 25, 60, 'NV019', '24.105', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.106
(5700, 370, 150, 125, 49, 32, 95, 'NV021', '24.106', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.107
(4900, 270, 120, 80, 37, 23, 65, 'NV022', '24.107', N'Nhà máy KCN A'),

-- Dữ liệu cho đơn hàng 24.108
(5300, 330, 140, 105, 46, 30, 85, 'NV033', '24.108', N'Nhà máy KCN A');




INSERT INTO ChiTieuKK (CO, SO2, O3, PM10, PM2dot5, NhietDo, NO2, MaNV, MaDH, ViTriLayMau)
VALUES
(1500.0, 65.2, 150.3, 250.0, 75.0, 45.0, 300.0, 'NV010', '24.001', N'Nhà máy KCN A'),
(1350.0, 55.1, 120.6, 200.5, 85.0, 40.5, 270.0, 'NV025', '24.002', N'Nhà máy KCN A'),
(1250.8, 70.4, 130.9, 300.3, 90.7, 38.7, 320.1, 'NV040', '24.003', N'Nhà máy KCN A'),
(1400.5, 80.3, 140.0, 350.0, 95.0, 50.0, 350.4, 'NV008', '24.005', N'Nhà máy KCN A'),
(1100.7, 60.0, 110.5, 180.3, 65.5, 35.5, 280.3, 'NV023', '24.006', N'Nhà máy KCN A'),
(1450.9, 72.0, 160.8, 400.0, 105.0, 48.0, 400.5, 'NV038', '24.007', N'Nhà máy KCN A'),
(1350.6, 50.0, 140.0, 300.3, 80.4, 46.5, 330.4, 'NV001', '24.009', N'Nhà máy KCN A'),
(1300.8, 55.5, 125.6, 250.7, 78.0, 42.5, 290.0, 'NV016', '24.010', N'Nhà máy KCN A'),
(1250.5, 60.7, 135.0, 230.8, 68.4, 47.8, 310.4, 'NV010', '24.011', N'Nhà máy KCN A'),
(1400.6, 75.0, 150.2, 400.5, 100.5, 49.2, 350.7, 'NV025', '24.012', N'Nhà máy KCN A'),
(1100.0, 50.2, 110.5, 200.0, 75.4, 37.5, 280.0, 'NV040', '24.013', N'Nhà máy KCN A'),
(1350.0, 65.1, 125.0, 250.4, 70.7, 43.8, 300.0, 'NV006', '24.015', N'Nhà máy KCN A'),
(1200.5, 60.3, 115.5, 210.0, 65.0, 41.0, 270.5, 'NV021', '24.016', N'Nhà máy KCN A'),
(900.3, 45.6, 95.0, 180.0, 55.3, 30.0, 200.6, 'NV036', '24.017', N'Nhà máy KCN A'),
(680.1, 40.5, 85.0, 160.0, 50.0, 33.0, 180.0, 'NV002', '24.019', N'Nhà máy KCN A'),
(780.0, 55.0, 92.5, 170.0, 45.0, 34.0, 190.3, 'NV017', '24.020', N'Nhà máy KCN A'),
(950.4, 70.0, 105.0, 220.0, 60.0, 38.5, 250.0, 'NV009', '24.021', N'Nhà máy KCN A'),
(650.0, 35.5, 75.0, 140.0, 50.0, 28.0, 180.0, 'NV024', '24.022', N'Nhà máy KCN A'),
(880.0, 50.0, 90.0, 190.0, 45.0, 36.0, 210.0, 'NV041', '24.023', N'Nhà máy KCN A'),
(1200.5, 60.3, 150.0, 350.0, 80.0, 45.0, 300.0, 'NV008', '24.025', N'Nhà máy KCN A'),
(800.5, 45.0, 95.0, 41.0, 27.5, 24.0, 110.5, 'NV027', '24.026', N'Nhà máy KCN A'),
(920.7, 60.1, 115.2, 48.0, 33.0, 32.0, 135.0, 'NV044', '24.027', N'Nhà máy KCN A'),
(670.2, 38.0, 92.7, 46.0, 26.5, 25.0, 92.3, 'NV010', '24.029', N'Nhà máy KCN A'),
(900.4, 57.2, 110.0, 44.5, 31.0, 30.0, 128.6, 'NV026', '24.030', N'Nhà máy KCN A'),
(18000.0, 145.0, 195.0, 52.0, 29.0, 26.0, 95.0, 'NV023', '24.031', N'Nhà máy KCN A'),
(18500.0, 130.0, 185.0, 48.0, 26.5, 23.5, 92.0, 'NV017', '24.032', N'Nhà máy KCN A'),
(21000.0, 170.0, 220.0, 58.0, 34.0, 29.0, 112.0, 'NV040', '24.033', N'Nhà máy KCN A'),
(19000.0, 140.0, 200.0, 53.0, 30.5, 28.0, 108.0, 'NV027', '24.035', N'Nhà máy KCN A'),
(17500.0, 105.0, 175.0, 47.0, 24.5, 25.0, 89.0, 'NV009', '24.036', N'Nhà máy KCN A'),
(21500.0, 165.0, 215.0, 63.0, 36.0, 31.0, 117.0, 'NV037', '24.037', N'Nhà máy KCN A'),
(16500.0, 95.0, 165.0, 38.0, 22.0, 22.0, 73.0, 'NV001', '24.039', N'Nhà máy KCN A'),
(24000.0, 160.0, 225.0, 68.0, 38.5, 33.0, 125.0, 'NV018', '24.040', N'Nhà máy KCN A'),
(18500.0, 135.0, 195.0, 51.0, 29.5, 27.0, 103.0, 'NV020', '24.041', N'Nhà máy KCN A'),
(18000.0, 115.0, 180.0, 46.0, 27.0, 24.0, 85.0, 'NV021', '24.042', N'Nhà máy KCN A'),
(20000.0, 150.0, 210.0, 54.0, 31.0, 28.0, 94.0, 'NV032', '24.043', N'Nhà máy KCN A'),
(19000.0, 120.0, 190.0, 49.0, 29.0, 26.5, 98.0, 'NV014', '24.045', N'Nhà máy KCN A'),
(22500.0, 155.0, 230.0, 67.0, 36.5, 31.5, 113.0, 'NV025', '24.046', N'Nhà máy KCN A'),
(19500.0, 145.0, 205.0, 59.0, 32.0, 29.0, 105.0, 'NV036', '24.047', N'Nhà máy KCN A'),
(18500.0, 125.0, 185.0, 52.0, 30.0, 27.0, 92.0, 'NV018', '24.049', N'Nhà máy KCN A'),
(21500.0, 140.0, 220.0, 61.0, 35.5, 30.0, 108.0, 'NV029', '24.050', N'Nhà máy KCN A'),
(4300.0, 100.5, 140.2, 50.5, 34.2, 27.3, 190.4, 'NV015', '24.051', N'Nhà máy KCN A'),
(2800.3, 75.0, 95.6, 38.7, 23.6, 24.5, 175.3, 'NV016', '24.052', N'Nhà máy KCN A'),
(2600.8, 80.0, 100.8, 42.3, 29.7, 26.8, 182.5, 'NV027', '24.053', N'Nhà máy KCN A'),
(4800.9, 125.7, 150.5, 58.0, 39.0, 28.5, 208.6, 'NV009', '24.055', N'Nhà máy KCN A'),
(3100.2, 80.5, 110.4, 40.2, 27.3, 25.0, 180.9, 'NV020', '24.056', N'Nhà máy KCN A'),
(4500.6, 120.3, 145.8, 54.7, 36.5, 28.7, 203.5, 'NV031', '24.057', N'Nhà máy KCN A'),
(3400.1, 90.0, 115.0, 48.3, 31.0, 26.5, 193.2, 'NV013', '24.059', N'Nhà máy KCN A'),
(3800.8, 105.4, 135.5, 52.0, 35.0, 27.8, 198.7, 'NV024', '24.060', N'Nhà máy KCN A'),
(4300.9, 110.8, 140.6, 55.5, 36.8, 28.9, 202.4, 'NV020', '24.061', N'Nhà máy KCN A'),
(1300.5, 70.8, 95.3, 37.2, 22.5, 21.3, 160.5, 'NV021', '24.062', N'Nhà máy KCN A'),
(2900.4, 85.0, 110.0, 41.8, 28.3, 25.7, 178.9, 'NV032', '24.063', N'Nhà máy KCN A'),
(4600.8, 115.6, 150.3, 57.5, 37.7, 29.0, 210.2, 'NV014', '24.065', N'Nhà máy KCN A'),
(3000.5, 88.2, 120.0, 44.2, 30.1, 26.0, 185.5, 'NV025', '24.066', N'Nhà máy KCN A'),
(3500.7, 95.7, 125.8, 46.7, 31.9, 27.3, 190.3, 'NV036', '24.067', N'Nhà máy KCN A'),
(4000.6, 102.0, 135.3, 50.0, 34.0, 28.0, 198.9, 'NV018', '24.069', N'Nhà máy KCN A'),
(4700.4, 125.2, 160.0, 60.5, 39.2, 30.5, 220.0, 'NV029', '24.070', N'Nhà máy KCN A'),
(1150.0, 85.5, 190.4, 47.0, 21.0, 26.8, 210.3, 'NV041', '24.071', N'Nhà máy KCN D'),
(800.3, 75.4, 170.0, 42.5, 19.3, 23.0, 185.0, 'NV042', '24.072', N'Nhà máy KCN A'),
(720.5, 70.8, 145.0, 39.0, 18.0, 21.5, 178.2, 'NV050', '24.073', N'Nhà máy KCN A'),
(920.0, 115.0, 185.7, 45.7, 24.0, 28.2, 215.0, 'NV035', '24.075', N'Nhà máy KCN A'),
(900.0, 105.0, 165.0, 40.5, 19.5, 25.0, 180.0, 'NV046', '24.076', N'Nhà máy KCN A'),
(850.0, 95.0, 160.0, 41.5, 20.0, 24.5, 190.0, 'NV050', '24.077', N'Nhà máy KCN A'),
(950.0, 115.0, 180.0, 43.5, 21.0, 26.0, 200.0, 'NV039', '24.079', N'Nhà máy KCN A'),
(990.0, 125.0, 195.0, 45.0, 22.0, 28.0, 220.0, 'NV050', '24.080', N'Nhà máy KCN A'),
(910.0, 100.0, 170.0, 42.5, 20.0, 26.0, 200.0, 'NV011', '24.081', N'Nhà máy KCN A'),
(870.0, 90.0, 155.0, 40.0, 18.0, 23.5, 180.0, 'NV003', '24.083', N'Nhà máy KCN A'),
(890.0, 98.0, 168.0, 41.0, 19.0, 24.0, 190.0, 'NV014', '24.084', N'Nhà máy KCN A'),
(910.0, 55.0, 70.0, 130.0, 45.0, 27.0, 160.0, 'NV006', '24.086', N'Nhà máy KCN A'),
(950.0, 110.0, 175.0, 43.5, 21.0, 26.5, 210.0, 'NV008', '24.088', N'Nhà máy KCN A'),
(1400.0, 85.0, 120.0, 180.0, 70.0, 35.0, 300.0, 'NV019', '24.089', N'Nhà máy KCN A'),
(980.0, 110.0, 180.0, 44.0, 21.0, 27.0, 220.0, 'NV030', '24.090', N'Nhà máy KCN A'),
(4500.7, 305.2, 122.0, 82.0, 37.5, 26.5, 52.3, 'NV011', '24.091', N'Nhà máy KCN A'),
(4200.5, 210.3, 105.0, 92.5, 44.0, 27.8, 72.4, 'NV003', '24.093', N'Nhà máy KCN A'),
(5800.2, 390.5, 155.6, 115.0, 49.5, 30.7, 95.1, 'NV014', '24.094', N'Nhà máy KCN A'),
(5400.3, 345.7, 112.5, 102.0, 41.3, 28.0, 65.2, 'NV006', '24.096', N'Nhà máy KCN A'),
(7200.6, 440.9, 132.5, 88.0, 39.0, 29.2, 82.5, 'NV008', '24.098', N'Nhà máy KCN A'),
(5100.9, 310.4, 143.7, 78.5, 33.8, 25.4, 58.6, 'NV019', '24.099', N'Nhà máy KCN A'),
(4700.8, 290.0, 128.2, 97.0, 37.0, 28.5, 67.1, 'NV030', '24.100', N'Nhà máy KCN A'),
(830.3, 52.7, 68.0, 135.0, 41.5, 27.5, 155.3, 'NV011', '24.101', N'Nhà máy KCN A'),
(1020.4, 62.5, 77.3, 148.0, 49.7, 30.2, 173.6, 'NV020', '24.102', N'Nhà máy KCN A'),
(5600.0, 405.0, 147.5, 112.3, 51.2, 32.1, 88.4, 'NV030', '24.103', N'Nhà máy KCN A'),
(5950.1, 355.9, 137.3, 103.2, 47.9, 29.8, 78.2, 'NV024', '24.104', N'Nhà máy KCN A'),
(5150.2, 320.7, 117.0, 92.3, 40.5, 26.0, 63.7, 'NV019', '24.105', N'Nhà máy KCN A'),
(5800.8, 375.5, 152.4, 128.0, 50.1, 33.0, 98.3, 'NV021', '24.106', N'Nhà máy KCN A'),
(4950.5, 275.0, 122.8, 82.7, 38.0, 24.5, 68.0, 'NV022', '24.107', N'Nhà máy KCN A'),
(5250.4, 335.2, 142.0, 108.3, 47.3, 31.7, 87.8, 'NV033', '24.108', N'Nhà máy KCN A');






-- Dữ liệu cho bảng NuocMat từ các mẫu "Nước mặt"
INSERT INTO NuocMat (TDS, NhietDo, pH, PO4, NH4, tongP, tongN, TOC, TSS, COD, DO, NO3, MaNV, MaDH, ViTriLayMau)
VALUES
-- Đơn hàng 24.001
(55.2, 25.5, 7.2, 1.1, 2.3, 0.9, 10.5, 45.7, 200.3, 75.4, 6.8, 15.3, 'NV005', '24.001', N'Sông Đồng Nai'),

-- Đơn hàng 24.002
(65.7, 28.3, 6.8, 0.8, 1.9, 1.2, 8.7, 38.9, 180.0, 65.2, 7.5, 12.8, 'NV020', '24.002', N'Sông Đồng Nai'),

-- Đơn hàng 24.003
(70.0, 30.1, 7.5, 1.5, 3.2, 1.1, 12.3, 40.2, 250.6, 85.1, 8.0, 18.4, 'NV035', '24.003', N'Sông Đồng Nai'),

-- Đơn hàng 24.004
(50.4, 26.2, 7.0, 1.2, 2.5, 1.0, 9.8, 37.0, 190.4, 72.0, 6.5, 14.9, 'NV050', '24.004', N'Sông Đồng Nai'),

-- Đơn hàng 24.005
(60.8, 27.0, 7.3, 1.0, 2.0, 0.8, 11.2, 42.5, 210.7, 78.3, 7.2, 16.6, 'NV003', '24.005', N'Sông Đồng Nai'),

-- Đơn hàng 24.006
(55.5, 25.8, 6.9, 0.7, 1.8, 0.9, 9.5, 35.4, 170.3, 60.9, 7.8, 11.5, 'NV018', '24.006', N'Sông Đồng Nai'),

-- Đơn hàng 24.007
(62.3, 29.0, 7.1, 1.3, 2.4, 1.4, 10.1, 39.8, 220.5, 80.6, 8.2, 15.0, 'NV033', '24.007', N'Sông Đồng Nai'),

-- Đơn hàng 24.008
(58.0, 26.7, 6.7, 0.9, 1.7, 1.0, 8.9, 36.5, 200.0, 70.0, 6.9, 12.7, 'NV048', '24.008', N'Sông Đồng Nai'),

-- Đơn hàng 24.010
(68.4, 28.5, 7.4, 1.2, 2.1, 1.3, 10.7, 41.0, 230.2, 88.4, 8.5, 17.3, 'NV011', '24.010', N'Sông Đồng Nai'),

    -- Dữ liệu cho đơn hàng 24.011
    (75.6, 24.5, 7.2, 0.8, 1.2, 0.5, 8.3, 50.1, 45.2, 32.5, 7.8, 12.1, 'NV005', '24.011', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.012
    (65.3, 26.7, 6.8, 1.2, 0.9, 0.6, 12.0, 45.7, 40.2, 29.8, 6.9, 10.5, 'NV020', '24.012', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.013
    (58.7, 23.4, 7.5, 1.0, 1.1, 0.7, 9.8, 42.6, 38.4, 27.1, 8.0, 11.2, 'NV035', '24.013', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.014
    (70.2, 25.6, 6.9, 0.9, 1.0, 0.6, 11.2, 48.9, 46.3, 31.4, 7.5, 13.8, 'NV001', '24.014', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.016
    (62.4, 24.8, 7.1, 1.1, 1.3, 0.8, 10.0, 49.0, 41.7, 30.9, 8.2, 15.6, 'NV016', '24.016', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.017
    (55.8, 22.9, 7.3, 1.0, 1.2, 0.7, 9.5, 40.5, 39.0, 28.2, 7.7, 12.9, 'NV031', '24.017', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.018
    (60.3, 24.0, 6.7, 0.8, 1.0, 0.5, 10.7, 47.3, 42.5, 34.7, 6.8, 14.0, 'NV046', '24.018', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.020
    (64.9, 25.3, 7.0, 1.2, 1.5, 0.9, 12.4, 43.1, 37.8, 30.5, 8.1, 13.3, 'NV012', '24.020', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.021
    (67.7, 26.2, 7.4, 1.1, 1.4, 0.7, 11.0, 46.8, 40.3, 28.9, 7.6, 12.7, 'NV002', '24.021', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.022
    (63.8, 25.0, 6.8, 0.7, 1.2, 0.6, 9.3, 49.5, 45.0, 31.0, 8.0, 14.9, 'NV017', '24.022', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.023
    (69.2, 27.1, 7.6, 0.9, 1.3, 0.8, 10.8, 50.0, 48.2, 33.2, 7.3, 13.5, 'NV036', '24.023', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.024
    (66.5, 25.7, 7.2, 1.0, 1.1, 0.7, 11.4, 45.6, 40.8, 28.7, 8.2, 15.0, 'NV003', '24.024', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.026
    (61.4, 23.5, 6.9, 1.2, 0.9, 0.6, 10.3, 44.3, 38.6, 30.2, 6.7, 14.2, 'NV019', '24.026', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.027
    (68.0, 24.2, 7.5, 1.1, 1.4, 0.8, 11.8, 48.5, 43.3, 32.0, 7.9, 12.6, 'NV038', '24.027', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.028
    (62.7, 26.0, 7.1, 0.8, 1.3, 0.5, 10.6, 47.2, 41.9, 30.4, 8.0, 13.1, 'NV005', '24.028', N'Sông Đồng Nai'),
    -- Dữ liệu cho đơn hàng 24.030
    (59.3, 25.8, 6.7, 1.0, 1.2, 0.9, 12.1, 45.8, 42.7, 29.5, 7.2, 14.4, 'NV020', '24.030', N'Sông Đồng Nai'),

-- Đơn hàng 24.031
(75.4, 27.5, 7.2, 1.1, 2.5, 1.3, 15.2, 80.0, 120.5, 45.2, 8.5, 10.4, 'NV012', '24.031', N'Sông Đồng Nai'),

-- Đơn hàng 24.032
(68.7, 25.8, 6.8, 0.9, 3.1, 1.1, 14.7, 70.2, 135.8, 50.0, 9.1, 12.8, 'NV006', '24.032', N'Sông Đồng Nai'),

-- Đơn hàng 24.033
(85.0, 29.3, 7.5, 1.0, 2.8, 1.4, 16.5, 78.3, 110.0, 42.3, 8.7, 11.0, 'NV031', '24.033', N'Sông Đồng Nai'),

-- Đơn hàng 24.034
(92.3, 26.1, 7.0, 1.2, 2.9, 1.2, 17.8, 90.5, 140.2, 48.7, 9.2, 13.5, 'NV019', '24.034', N'Sông Đồng Nai'),

-- Đơn hàng 24.036
(77.6, 28.0, 7.1, 1.3, 2.6, 1.0, 15.0, 85.7, 125.4, 46.0, 8.9, 12.2, 'NV015', '24.036', N'Sông Đồng Nai'),

-- Đơn hàng 24.037
(80.2, 27.2, 7.3, 1.4, 2.7, 1.5, 16.0, 88.4, 130.5, 47.1, 9.0, 13.0, 'NV004', '24.037', N'Sông Đồng Nai'),

-- Đơn hàng 24.038
(79.8, 25.9, 6.9, 0.8, 2.4, 1.3, 14.5, 83.6, 121.8, 44.0, 8.4, 11.9, 'NV025', '24.038', N'Sông Đồng Nai'),

-- Đơn hàng 24.040
(74.5, 27.7, 7.4, 1.1, 2.8, 1.2, 15.8, 81.0, 118.0, 43.5, 8.6, 12.3, 'NV041', '24.040', N'Sông Đồng Nai'),

-- Đơn hàng 24.041
(73.0, 26.5, 7.2, 1.0, 2.3, 1.3, 14.3, 80.8, 123.2, 44.7, 8.7, 11.7, 'NV010', '24.041', N'Sông Đồng Nai'),

-- Đơn hàng 24.042
(78.5, 28.3, 7.3, 1.2, 2.9, 1.1, 16.2, 84.9, 127.5, 46.3, 9.3, 12.6, 'NV011', '24.042', N'Sông Đồng Nai'),

-- Đơn hàng 24.043
(81.6, 29.1, 7.5, 1.3, 2.7, 1.4, 17.0, 89.2, 134.8, 47.8, 9.5, 13.2, 'NV022', '24.043', N'Sông Đồng Nai'),

-- Đơn hàng 24.044
(76.3, 26.8, 7.0, 0.9, 2.5, 1.2, 15.5, 86.1, 129.3, 45.6, 8.8, 12.5, 'NV023', '24.044', N'Sông Đồng Nai'),

-- Đơn hàng 24.046
(82.4, 28.6, 7.6, 1.5, 3.0, 1.3, 18.2, 91.4, 140.5, 48.5, 9.6, 13.7, 'NV015', '24.046', N'Sông Đồng Nai'),

-- Đơn hàng 24.047
(70.5, 25.4, 6.8, 0.8, 2.2, 1.0, 13.5, 78.2, 118.9, 41.2, 8.3, 11.2, 'NV026', '24.047', N'Sông Đồng Nai'),

-- Đơn hàng 24.048
(84.7, 29.7, 7.7, 1.4, 2.9, 1.6, 17.5, 92.0, 142.0, 49.0, 9.7, 14.0, 'NV027', '24.048', N'Sông Đồng Nai'),

-- Đơn hàng 24.050
(72.8, 27.0, 7.1, 1.2, 2.4, 1.2, 14.8, 82.6, 124.6, 43.8, 8.9, 12.0, 'NV019', '24.050', N'Sông Đồng Nai'),

-- Đơn hàng 24.051
(75.2, 25.5, 7.2, 0.8, 1.5, 0.7, 10.3, 40.5, 250.0, 60.0, 8.0, 15.2, 'NV005', '24.051', N'Sông Đồng Nai'),

-- Đơn hàng 24.052
(68.3, 27.0, 6.9, 0.9, 2.1, 1.0, 12.0, 30.4, 260.0, 50.0, 9.0, 12.5, 'NV006', '24.052', N'Sông Đồng Nai'),

-- Đơn hàng 24.053
(80.0, 24.0, 7.0, 1.2, 3.2, 1.5, 15.0, 50.0, 300.0, 40.0, 7.0, 10.0, 'NV017', '24.053', N'Sông Đồng Nai'),

-- Đơn hàng 24.054
(70.5, 22.0, 7.5, 0.7, 1.8, 0.9, 8.5, 35.0, 200.0, 55.0, 8.5, 20.0, 'NV018', '24.054', N'Sông Đồng Nai'),

-- Đơn hàng 24.056
(85.0, 26.5, 7.3, 1.0, 1.9, 1.1, 9.0, 25.5, 280.0, 45.0, 10.0, 18.3, 'NV010', '24.056', N'Sông Đồng Nai'),

-- Đơn hàng 24.057
(90.3, 28.0, 6.8, 1.1, 2.0, 1.3, 12.2, 33.7, 275.0, 52.0, 9.2, 22.0, 'NV021', '24.057', N'Sông Đồng Nai'),

-- Đơn hàng 24.058
(72.0, 24.7, 7.4, 0.8, 1.4, 0.6, 7.5, 38.2, 250.0, 48.0, 9.5, 14.0, 'NV022', '24.058', N'Sông Đồng Nai'),

-- Đơn hàng 24.060
(65.0, 29.0, 7.0, 1.2, 1.7, 0.8, 11.0, 45.5, 300.0, 65.0, 8.0, 19.0, 'NV014', '24.060', N'Sông Đồng Nai'),

-- Đơn hàng 24.061
(78.5, 23.0, 6.9, 1.0, 1.6, 0.7, 8.0, 32.0, 270.0, 58.0, 7.8, 12.3, 'NV010', '24.061', N'Sông Đồng Nai'),

-- Đơn hàng 24.062
(85.2, 25.8, 7.1, 0.9, 1.2, 0.5, 6.0, 40.8, 240.0, 50.0, 8.3, 10.2, 'NV011', '24.062', N'Sông Đồng Nai'),

(34.8, 25.0, 7.1, 0.7, 1.1, 0.9, 12.0, 44.0, 95, 58, 8.2, 19.5, 'NV022', '24.063', N'Sông Đồng Nai'),

-- Đơn hàng 24.064
(68.7, 27.2, 7.2, 1.1, 2.5, 0.9, 9.5, 36.0, 260.0, 42.0, 9.0, 20.5, 'NV023', '24.064', N'Sông Đồng Nai'),

-- Đơn hàng 24.066
(50.2, 25.3, 7.1, 0.8, 0.5, 0.6, 5.2, 12.4, 200.3, 45.8, 8.0, 20.1, 'NV015', '24.066', N'Sông Đồng Nai'),

-- Đơn hàng 24.067
(65.0, 30.2, 6.8, 1.1, 0.4, 1.2, 6.8, 10.0, 180.0, 40.5, 9.0, 18.5, 'NV026', '24.067', N'Sông Đồng Nai'),

-- Đơn hàng 24.068
(55.8, 28.5, 7.5, 0.9, 1.2, 0.8, 8.0, 15.6, 210.0, 50.0, 7.5, 22.0, 'NV027', '24.068', N'Sông Đồng Nai'),

-- Đơn hàng 24.070
(70.3, 24.7, 6.9, 1.0, 0.8, 0.7, 4.5, 18.0, 190.4, 48.3, 6.8, 25.0, 'NV019', '24.070', N'Sông Đồng Nai'),

-- Đơn hàng 24.071
(40.6, 27.0, 7.2, 0.6, 1.5, 0.9, 7.0, 20.3, 150.5, 55.0, 9.2, 19.0, 'NV031', '24.071', N'Sông Đồng Nai'),

-- Đơn hàng 24.072
(75.0, 29.5, 7.0, 1.3, 0.3, 1.1, 6.5, 17.8, 220.0, 60.5, 8.5, 23.0, 'NV032', '24.072', N'Sông Đồng Nai'),

(36.0, 25.5, 7.3, 0.9, 1.3, 1.1, 13.0, 46.5, 102, 61, 8.7, 20.5, 'NV043', '24.073', N'Sông Đồng Nai'),

-- Đơn hàng 24.074
(62.4, 26.8, 7.4, 0.7, 0.6, 1.0, 8.8, 19.6, 200.7, 58.0, 10.0, 24.5, 'NV044', '24.074', N'Sông Đồng Nai'),

(35.5, 25.2, 7.2, 0.8, 1.2, 1.0, 12.7, 45.5, 98, 59, 8.6, 20.2, 'NV036', '24.076', N'Sông Đồng Nai'),

-- Đơn hàng 24.077
(58.0, 25.0, 6.7, 1.2, 0.5, 1.3, 9.2, 15.2, 180.9, 50.7, 7.8, 21.3, 'NV047', '24.077', N'Sông Đồng Nai'),

-- Đơn hàng 24.078
(49.5, 28.0, 7.3, 0.8, 0.7, 0.8, 5.9, 13.4, 160.4, 46.2, 6.7, 22.5, 'NV048', '24.078', N'Sông Đồng Nai'),

-- Đơn hàng 24.080
(68.2, 29.3, 7.1, 0.9, 0.9, 0.7, 7.4, 14.8, 210.0, 55.5, 8.4, 20.9, 'NV040', '24.080', N'Sông Đồng Nai'),

-- Đơn hàng 24.081
(45.7, 25.4, 7.1, 0.8, 1.2, 0.9, 8.5, 45.2, 250.3, 65.1, 6.8, 12.3, 'NV001', '24.081', N'Sông Đồng Nai'),

-- Đơn hàng 24.082
(52.3, 28.7, 6.9, 1.1, 2.0, 1.0, 9.8, 48.9, 300.0, 70.4, 7.2, 14.7, 'NV002', '24.082', N'Sông Đồng Nai'),

-- Đơn hàng 24.083
(48.9, 23.1, 7.5, 0.9, 1.8, 0.7, 10.2, 43.0, 210.0, 50.5, 6.5, 10.8, 'NV013', '24.083', N'Sông Đồng Nai'),

-- Đơn hàng 24.084
(50.1, 26.5, 6.8, 1.2, 1.6, 1.1, 9.0, 46.3, 260.5, 75.0, 8.0, 13.4, 'NV004', '24.084', N'Sông Đồng Nai'),

-- Đơn hàng 24.085
(55.0, 27.3, 7.0, 1.0, 1.4, 0.8, 7.9, 50.2, 270.8, 80.1, 7.7, 11.2, 'NV015', '24.085', N'Sông Đồng Nai'),

-- Đơn hàng 24.086
(49.5, 24.0, 7.3, 0.7, 1.9, 1.0, 8.8, 40.5, 230.0, 65.8, 6.9, 12.6, 'NV016', '24.086', N'Sông Đồng Nai'),

-- Đơn hàng 24.087
(46.7, 22.8, 7.2, 1.3, 1.7, 0.9, 8.2, 42.0, 200.5, 60.3, 6.7, 10.5, 'NV017', '24.087', N'Sông Đồng Nai'),

-- Đơn hàng 24.088
(53.2, 25.7, 7.4, 0.8, 2.1, 1.2, 9.5, 47.5, 280.0, 68.5, 7.8, 14.0, 'NV028', '24.088', N'Sông Đồng Nai'),

-- Đơn hàng 24.089
(50.8, 26.3, 6.7, 1.0, 1.3, 0.6, 8.0, 45.8, 240.4, 72.0, 8.1, 11.7, 'NV009', '24.089', N'Sông Đồng Nai'),

-- Đơn hàng 24.090
(44.9, 24.9, 7.1, 1.2, 1.5, 1.1, 9.2, 46.2, 220.7, 55.4, 6.4, 13.5, 'NV020', '24.090', N'Sông Đồng Nai'),

-- Đơn hàng 24.091
(47.2, 23.5, 7.6, 0.9, 1.8, 0.7, 10.0, 40.1, 210.3, 58.2, 6.2, 12.1, 'NV001', '24.091', N'Sông Đồng Nai'),

-- Đơn hàng 24.092
(51.5, 26.9, 6.9, 1.4, 1.9, 1.0, 8.7, 43.9, 250.2, 60.0, 7.1, 12.9, 'NV002', '24.092', N'Sông Đồng Nai'),

-- Đơn hàng 24.093
(49.8, 27.0, 7.0, 0.7, 1.6, 0.9, 8.5, 42.7, 230.8, 66.3, 6.6, 13.2, 'NV013', '24.093', N'Sông Đồng Nai'),

-- Đơn hàng 24.094
(48.5, 25.2, 6.8, 1.2, 1.7, 1.3, 9.8, 44.0, 240.1, 70.8, 7.4, 11.9, 'NV004', '24.094', N'Sông Đồng Nai'),

-- Đơn hàng 24.095
(46.3, 22.4, 7.3, 1.1, 2.0, 0.8, 7.4, 39.5, 210.0, 50.7, 6.3, 10.8, 'NV015', '24.095', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.096
(35.2, 25.3, 7.2, 0.8, 1.2, 1.0, 12.5, 45.0, 100, 60, 8.5, 20.0, 'NV016', '24.096', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.097
(40.1, 26.8, 6.9, 1.5, 2.3, 1.2, 15.0, 48.7, 120, 55, 7.8, 18.2, 'NV017', '24.097', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.098
(28.5, 27.2, 7.4, 0.9, 1.0, 0.8, 10.0, 38.5, 80, 50, 9.2, 22.5, 'NV028', '24.098', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.099
(45.3, 23.5, 7.0, 1.2, 1.8, 1.1, 13.2, 42.0, 90, 65, 8.1, 19.8, 'NV009', '24.099', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.100
(32.0, 24.7, 7.1, 1.0, 1.5, 1.3, 11.5, 40.3, 85, 52, 9.0, 21.0, 'NV020', '24.100', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.101
(37.5, 25.0, 7.2, 0.7, 1.0, 0.9, 12.0, 46.5, 95, 70, 8.8, 17.0, 'NV001', '24.101', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.102
(42.7, 28.0, 6.8, 1.1, 2.0, 1.4, 14.0, 50.0, 110, 62, 7.5, 23.0, 'NV040', '24.102', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.104
(29.0, 27.5, 7.5, 0.6, 0.8, 1.0, 11.0, 44.0, 88, 58, 9.5, 16.8, 'NV015', '24.104', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.105
(35.0, 25.8, 7.0, 0.8, 1.2, 1.2, 12.8, 41.2, 92, 59, 8.9, 20.0, 'NV008', '24.105', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.106
(38.9, 24.5, 7.3, 1.3, 1.7, 1.5, 13.5, 48.3, 100, 64, 8.4, 18.5, 'NV011', '24.106', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.107
(33.0, 26.7, 7.6, 0.5, 0.7, 1.0, 10.5, 39.8, 75, 55, 9.8, 15.0, 'NV012', '24.107', N'Sông Đồng Nai'),

-- Dữ liệu từ bảng Mau, đơn hàng 24.108
(41.2, 29.0, 6.9, 1.4, 1.9, 1.3, 14.5, 49.5, 105, 66, 7.2, 24.0, 'NV023', '24.108', N'Sông Đồng Nai');





-- Thêm dữ liệu vào bảng ChiTieuNuocMat
INSERT INTO ChiTieuNuocMat (TDS, NhietDo, pH, PO4, NH4, tongP, tongN, TOC, TSS, COD, DO, NO3, MaNV, MaDH, ViTriLayMau)
VALUES
-- Đơn hàng 24.001
(50.0, 22.5, 6.8, 1.0, 2.0, 0.7, 9.0, 40.0, 180.0, 70.0, 6.0, 14.0, 'NV005', '24.001', N'Sông Đồng Nai'),

-- Đơn hàng 24.002
(60.0, 25.0, 6.5, 0.7, 1.5, 0.8, 7.5, 35.0, 170.0, 60.0, 7.0, 11.0, 'NV020', '24.002', N'Sông Đồng Nai'),

-- Đơn hàng 24.003
(65.0, 28.0, 7.0, 1.2, 3.0, 1.0, 10.0, 38.0, 240.0, 80.0, 8.0, 17.0, 'NV035', '24.003', N'Sông Đồng Nai'),

-- Đơn hàng 24.004
(48.0, 23.0, 6.9, 0.9, 2.2, 0.6, 8.5, 32.0, 160.0, 55.0, 6.2, 13.0, 'NV050', '24.004', N'Sông Đồng Nai'),

-- Đơn hàng 24.005
(57.0, 24.5, 7.2, 1.1, 1.8, 0.9, 10.5, 39.5, 190.0, 65.0, 7.5, 15.0, 'NV003', '24.005', N'Sông Đồng Nai'),

-- Đơn hàng 24.006
(53.0, 22.8, 6.7, 0.6, 1.6, 0.8, 8.7, 33.0, 150.0, 58.0, 7.2, 10.0, 'NV018', '24.006', N'Sông Đồng Nai'),

-- Đơn hàng 24.007
(59.0, 27.0, 7.0, 1.0, 2.0, 1.2, 9.5, 37.0, 200.0, 75.0, 8.0, 14.0, 'NV033', '24.007', N'Sông Đồng Nai'),

-- Đơn hàng 24.008
(54.0, 23.5, 6.6, 0.8, 1.4, 0.7, 8.2, 34.0, 180.0, 65.0, 6.5, 11.0, 'NV048', '24.008', N'Sông Đồng Nai'),

-- Đơn hàng 24.010
(62.0, 26.5, 7.3, 1.1, 2.2, 1.1, 9.8, 36.0, 210.0, 82.0, 8.5, 16.0, 'NV011', '24.010', N'Sông Đồng Nai'),

-- Đơn hàng 24.011
(70.0, 23.0, 7.1, 0.7, 1.1, 0.4, 7.8, 42.0, 42.0, 30.0, 7.6, 11.5, 'NV005', '24.011', N'Sông Đồng Nai'),

-- Đơn hàng 24.012
(63.0, 24.0, 6.6, 1.0, 0.8, 0.5, 10.0, 40.0, 38.0, 28.0, 6.8, 9.8, 'NV020', '24.012', N'Sông Đồng Nai'),

-- Đơn hàng 24.013
(55.0, 22.0, 7.4, 0.9, 1.0, 0.6, 8.5, 38.0, 36.0, 26.0, 8.0, 10.5, 'NV035', '24.013', N'Sông Đồng Nai'),

-- Đơn hàng 24.014
(67.0, 23.5, 6.8, 0.8, 0.9, 0.5, 10.5, 43.0, 44.0, 29.0, 7.2, 13.0, 'NV001', '24.014', N'Sông Đồng Nai'),

-- Đơn hàng 24.016
(60.0, 22.5, 7.0, 1.0, 1.2, 0.7, 9.2, 44.0, 40.0, 29.5, 8.0, 14.5, 'NV016', '24.016', N'Sông Đồng Nai'),

-- Đơn hàng 24.017
(54.0, 21.5, 7.2, 0.9, 1.0, 0.6, 8.7, 36.0, 37.0, 27.0, 7.7, 12.5, 'NV031', '24.017', N'Sông Đồng Nai'),

-- Đơn hàng 24.018
(58.0, 22.0, 6.5, 0.7, 0.8, 0.4, 9.5, 41.0, 41.0, 32.0, 6.5, 13.0, 'NV046', '24.018', N'Sông Đồng Nai'),

-- Đơn hàng 24.020
(61.0, 23.8, 6.9, 1.0, 1.3, 0.8, 11.0, 39.0, 36.0, 29.0, 8.1, 12.8, 'NV012', '24.020', N'Sông Đồng Nai'),

-- Dữ liệu cho đơn hàng 24.021
(68.9, 26.9, 7.5, 1.0, 1.5, 0.8, 12.1, 48.2, 41.0, 29.7, 7.7, 13.4, 'NV002', '24.021', N'Sông Đồng Nai'),
-- Dữ liệu cho đơn hàng 24.022
(64.5, 25.5, 7.1, 0.8, 1.3, 0.7, 10.1, 50.4, 46.0, 32.1, 8.3, 15.2, 'NV017', '24.022', N'Sông Đồng Nai'),
-- Dữ liệu cho đơn hàng 24.023
(70.1, 27.5, 7.7, 1.1, 1.4, 0.9, 11.2, 51.0, 49.5, 34.3, 7.4, 14.6, 'NV036', '24.023', N'Sông Đồng Nai'),
-- Dữ liệu cho đơn hàng 24.024
(67.2, 26.2, 7.3, 1.2, 1.2, 0.8, 12.3, 47.8, 42.2, 30.1, 8.1, 16.0, 'NV003', '24.024', N'Sông Đồng Nai'),
-- Dữ liệu cho đơn hàng 24.026
(62.1, 24.1, 7.0, 1.0, 1.0, 0.7, 10.8, 45.0, 39.0, 31.3, 6.9, 14.5, 'NV019', '24.026', N'Sông Đồng Nai'),
-- Dữ liệu cho đơn hàng 24.027
(69.5, 25.0, 7.6, 1.2, 1.5, 0.9, 12.5, 50.2, 44.5, 33.1, 7.8, 13.2, 'NV038', '24.027', N'Sông Đồng Nai'),
-- Dữ liệu cho đơn hàng 24.028
(63.8, 26.8, 7.2, 0.9, 1.4, 0.6, 11.3, 48.0, 42.8, 31.0, 8.1, 14.3, 'NV005', '24.028', N'Sông Đồng Nai'),
-- Dữ liệu cho đơn hàng 24.030
(60.0, 26.5, 6.8, 1.1, 1.3, 1.0, 12.8, 46.5, 43.0, 30.0, 7.4, 15.0, 'NV020', '24.030', N'Sông Đồng Nai'),
-- Đơn hàng 24.031
(76.0, 28.1, 7.4, 1.2, 2.4, 1.2, 14.8, 82.0, 122.3, 46.1, 8.6, 11.2, 'NV012', '24.031', N'Sông Đồng Nai'),
-- Đơn hàng 24.032
(69.5, 26.4, 6.9, 1.0, 3.2, 1.0, 13.9, 72.3, 136.5, 51.2, 9.0, 13.1, 'NV006', '24.032', N'Sông Đồng Nai'),
-- Đơn hàng 24.033
(86.2, 29.9, 7.6, 1.2, 3.0, 1.5, 16.8, 79.0, 112.3, 43.1, 8.8, 11.8, 'NV031', '24.033', N'Sông Đồng Nai'),
-- Đơn hàng 24.034
(93.5, 27.0, 7.1, 1.1, 3.0, 1.3, 18.0, 92.0, 141.5, 49.3, 9.5, 14.1, 'NV019', '24.034', N'Sông Đồng Nai'),
-- Đơn hàng 24.036
(78.5, 28.5, 7.3, 1.4, 2.7, 1.1, 15.5, 87.0, 126.7, 47.4, 9.2, 13.5, 'NV015', '24.036', N'Sông Đồng Nai'),
-- Đơn hàng 24.037
(81.3, 27.9, 7.5, 1.5, 2.8, 1.6, 16.2, 89.3, 131.0, 48.5, 9.1, 13.8, 'NV004', '24.037', N'Sông Đồng Nai'),
-- Đơn hàng 24.038
(80.5, 26.6, 7.0, 0.9, 2.5, 1.4, 14.9, 85.0, 122.0, 44.8, 8.3, 12.6, 'NV025', '24.038', N'Sông Đồng Nai'),
-- Đơn hàng 24.040
(75.6, 28.3, 7.5, 1.2, 2.9, 1.3, 16.0, 82.5, 119.0, 44.0, 8.7, 13.2, 'NV041', '24.040', N'Sông Đồng Nai'),
-- Đơn hàng 24.041
(74.5, 27.5, 7.3, 0.9, 2.0, 1.4, 15.2, 79.2, 120.0, 44.5, 9.0, 12.0, 'NV010', '24.041', N'Sông Đồng Nai'),

-- Đơn hàng 24.042
(72.4, 29.0, 7.4, 1.1, 3.5, 1.6, 16.7, 83.0, 125.0, 47.0, 8.5, 13.5, 'NV011', '24.042', N'Sông Đồng Nai'),

-- Đơn hàng 24.043
(76.9, 28.5, 7.2, 0.8, 2.3, 1.1, 14.5, 78.4, 130.5, 46.5, 9.2, 11.8, 'NV022', '24.043', N'Sông Đồng Nai'),

-- Đơn hàng 24.044
(80.5, 30.0, 7.0, 1.2, 2.7, 1.2, 17.0, 90.3, 138.0, 50.0, 10.0, 15.5, 'NV023', '24.044', N'Sông Đồng Nai'),

-- Đơn hàng 24.046
(68.2, 26.7, 7.1, 1.0, 1.9, 1.0, 13.2, 69.7, 110.0, 42.3, 7.8, 10.2, 'NV015', '24.046', N'Sông Đồng Nai'),

-- Đơn hàng 24.047
(73.8, 25.0, 7.6, 0.7, 1.8, 0.9, 11.5, 71.0, 118.5, 41.8, 8.1, 10.0, 'NV026', '24.047', N'Sông Đồng Nai'),

-- Đơn hàng 24.048
(83.7, 28.4, 7.8, 1.3, 2.6, 1.5, 15.8, 89.5, 133.4, 49.5, 9.7, 14.8, 'NV027', '24.048', N'Sông Đồng Nai'),

-- Đơn hàng 24.050
(66.4, 24.3, 7.1, 0.6, 1.2, 0.7, 10.2, 60.8, 102.0, 38.6, 7.5, 9.0, 'NV019', '24.050', N'Sông Đồng Nai'),

-- Đơn hàng 24.051
(70.2, 22.5, 6.9, 0.5, 1.4, 0.8, 8.7, 55.6, 115.0, 40.5, 7.3, 12.1, 'NV005', '24.051', N'Sông Đồng Nai'),

-- Đơn hàng 24.052
(63.8, 26.0, 7.0, 0.8, 2.0, 0.9, 11.4, 58.0, 120.5, 45.2, 8.2, 14.5, 'NV006', '24.052', N'Sông Đồng Nai'),

-- Đơn hàng 24.053
(78.0, 24.5, 7.3, 1.1, 3.0, 1.3, 14.8, 67.0, 128.0, 48.0, 8.9, 16.3, 'NV017', '24.053', N'Sông Đồng Nai'),

-- Đơn hàng 24.054
(65.5, 23.7, 7.4, 0.9, 2.1, 1.0, 12.0, 50.0, 110.0, 39.0, 8.3, 10.5, 'NV018', '24.054', N'Sông Đồng Nai'),

-- Đơn hàng 24.056
(82.0, 29.7, 7.7, 1.5, 3.2, 1.4, 17.5, 92.5, 140.0, 49.8, 9.8, 13.9, 'NV010', '24.056', N'Sông Đồng Nai'),

-- Đơn hàng 24.057
(88.5, 27.0, 7.6, 1.4, 2.8, 1.2, 16.8, 85.0, 135.0, 47.5, 9.6, 12.8, 'NV021', '24.057', N'Sông Đồng Nai'),

-- Đơn hàng 24.058
(72.7, 28.0, 6.8, 0.6, 1.3, 0.7, 9.5, 68.0, 122.0, 45.0, 8.5, 11.2, 'NV022', '24.058', N'Sông Đồng Nai'),

-- Đơn hàng 24.060
(67.8, 25.4, 7.5, 1.2, 2.4, 1.1, 13.6, 77.4, 129.0, 46.7, 8.7, 12.0, 'NV014', '24.060', N'Sông Đồng Nai'),
(78.5, 23.0, 6.9, 1.0, 1.6, 0.7, 8.0, 32.0, 270.0, 58.0, 7.8, 12.3, 'NV010', '24.061', N'Sông Đồng Nai'),
(85.2, 25.8, 7.1, 0.9, 1.2, 0.5, 6.0, 40.8, 240.0, 50.0, 8.3, 10.2, 'NV011', '24.062', N'Sông Đồng Nai'),
(34.8, 25.0, 7.1, 0.7, 1.1, 0.9, 12.0, 44.0, 95.0, 58.0, 8.2, 19.5, 'NV022', '24.063', N'Sông Đồng Nai'),
(68.7, 27.2, 7.2, 1.1, 2.5, 0.9, 9.5, 36.0, 260.0, 42.0, 9.0, 20.5, 'NV023', '24.064', N'Sông Đồng Nai'),
(50.2, 25.3, 7.1, 0.8, 0.5, 0.6, 5.2, 12.4, 200.3, 45.8, 8.0, 20.1, 'NV015', '24.066', N'Sông Đồng Nai'),
(65.0, 30.2, 6.8, 1.1, 0.4, 1.2, 6.8, 10.0, 180.0, 40.5, 9.0, 18.5, 'NV026', '24.067', N'Sông Đồng Nai'),
(55.8, 28.5, 7.5, 0.9, 1.2, 0.8, 8.0, 15.6, 210.0, 50.0, 7.5, 22.0, 'NV027', '24.068', N'Sông Đồng Nai'),
(70.3, 24.7, 6.9, 1.0, 0.8, 0.7, 4.5, 18.0, 190.4, 48.3, 6.8, 25.0, 'NV019', '24.070', N'Sông Đồng Nai'),
(40.6, 27.0, 7.2, 0.6, 1.5, 0.9, 7.0, 20.3, 150.5, 55.0, 9.2, 19.0, 'NV031', '24.071', N'Sông Đồng Nai'),
(75.0, 29.5, 7.0, 1.3, 0.3, 1.1, 6.5, 17.8, 220.0, 60.5, 8.5, 23.0, 'NV032', '24.072', N'Sông Đồng Nai'),
(36.0, 25.5, 7.3, 0.9, 1.3, 1.1, 13.0, 46.5, 102.0, 61.0, 8.7, 20.5, 'NV043', '24.073', N'Sông Đồng Nai'),
(62.4, 26.8, 7.4, 0.7, 0.6, 1.0, 8.8, 19.6, 200.7, 58.0, 10.0, 24.5, 'NV044', '24.074', N'Sông Đồng Nai'),
(35.5, 25.2, 7.2, 0.8, 1.2, 1.0, 12.7, 45.5, 98.0, 59.0, 8.6, 20.2, 'NV036', '24.076', N'Sông Đồng Nai'),
(58.0, 25.0, 6.7, 1.2, 0.5, 1.3, 9.2, 15.2, 180.9, 50.7, 7.8, 21.3, 'NV047', '24.077', N'Sông Đồng Nai'),
(49.5, 28.0, 7.3, 0.8, 0.7, 0.8, 5.9, 13.4, 160.4, 46.2, 6.7, 22.5, 'NV048', '24.078', N'Sông Đồng Nai'),
(68.2, 29.3, 7.1, 0.9, 0.9, 0.7, 7.4, 14.8, 210.0, 55.5, 8.4, 20.9, 'NV040', '24.080', N'Sông Đồng Nai'),
-- Đơn hàng 24.081
(8.3, 25.4, 7.1, 1.2, 2.5, 1.8, 12.3, 70.0, 400.0, 85.0, 9.5, 40.0, 'NV001', '24.081', N'Sông Đồng Nai'),
-- Đơn hàng 24.082
(6.7, 28.7, 6.9, 1.5, 3.0, 1.9, 15.0, 88.5, 450.0, 95.0, 10.0, 30.0, 'NV002', '24.082', N'Sông Đồng Nai'),
-- Đơn hàng 24.083
(9.5, 23.1, 7.5, 1.0, 1.8, 1.5, 10.5, 65.0, 350.0, 78.5, 8.0, 28.0, 'NV013', '24.083', N'Sông Đồng Nai'),
-- Đơn hàng 24.084
(4.8, 26.5, 6.8, 1.3, 2.0, 1.7, 14.2, 59.5, 410.0, 85.0, 11.0, 38.0, 'NV004', '24.084', N'Sông Đồng Nai'),
-- Đơn hàng 24.085
(3.5, 27.3, 7.0, 1.1, 3.8, 1.6, 12.0, 71.5, 480.0, 92.0, 12.0, 35.0, 'NV015', '24.085', N'Sông Đồng Nai'),
-- Đơn hàng 24.086
(7.1, 24.0, 7.3, 1.0, 4.5, 1.9, 16.8, 75.0, 470.0, 90.0, 10.5, 43.0, 'NV016', '24.086', N'Sông Đồng Nai'),
-- Đơn hàng 24.087
(5.6, 22.8, 7.2, 1.1, 3.0, 1.6, 13.5, 80.0, 410.0, 82.5, 9.0, 30.5, 'NV017', '24.087', N'Sông Đồng Nai'),
-- Đơn hàng 24.088
(6.9, 25.7, 7.4, 1.4, 3.5, 1.8, 17.5, 85.0, 490.0, 97.0, 14.0, 45.0, 'NV028', '24.088', N'Sông Đồng Nai'),
-- Đơn hàng 24.089
(4.3, 26.3, 6.7, 1.0, 2.2, 1.4, 15.0, 73.0, 440.0, 88.0, 11.0, 41.0, 'NV009', '24.089', N'Sông Đồng Nai'),
-- Đơn hàng 24.090
(5.9, 24.9, 7.1, 1.2, 3.5, 1.7, 14.0, 68.0, 420.0, 84.0, 12.5, 42.0, 'NV020', '24.090', N'Sông Đồng Nai'),
-- Đơn hàng 24.091
(8.1, 23.5, 7.6, 1.0, 2.0, 1.6, 13.8, 67.5, 410.0, 81.0, 13.0, 37.5, 'NV001', '24.091', N'Sông Đồng Nai'),
-- Đơn hàng 24.092
(6.8, 26.9, 6.9, 1.3, 4.0, 1.5, 16.0, 72.5, 460.0, 92.0, 15.0, 44.5, 'NV002', '24.092', N'Sông Đồng Nai'),
-- Đơn hàng 24.093
(4.7, 27.0, 7.0, 1.1, 3.5, 1.8, 15.5, 85.5, 490.0, 99.5, 13.5, 40.0, 'NV013', '24.093', N'Sông Đồng Nai'),
-- Đơn hàng 24.094
(6.3, 25.2, 6.8, 1.2, 2.5, 1.9, 14.8, 66.0, 430.0, 89.0, 11.5, 34.5, 'NV004', '24.094', N'Sông Đồng Nai'),
-- Đơn hàng 24.095
(3.9, 22.4, 7.3, 0.9, 2.7, 1.3, 12.0, 69.5, 390.0, 75.5, 9.8, 32.0, 'NV015', '24.095', N'Sông Đồng Nai'),
-- Đơn hàng 24.096
(2.5, 27.5, 6.9, 1.1, 3.2, 1.7, 16.3, 78.0, 480.0, 98.5, 10.2, 42.5, 'NV016','24.096', N'Sông Đồng Nai'),
-- Đơn hàng 24.097
(7.4, 26.8, 7.2, 1.3, 3.7, 1.9, 18.0, 89.5, 460.0, 91.5, 12.8, 43.0, 'NV017', '24.097', N'Sông Đồng Nai'),
-- Đơn hàng 24.098
(4.2, 27.2, 6.9, 0.9, 2.8, 1.5, 17.2, 81.0, 450.0, 87.5, 14.0, 39.5, 'NV028', '24.098', N'Sông Đồng Nai'),
-- Đơn hàng 24.099
(6.0, 23.5, 7.3, 1.1, 3.1, 1.8, 16.5, 77.0, 430.0, 88.0, 13.5, 37.0, 'NV009', '24.099', N'Sông Đồng Nai'),
-- Đơn hàng 24.100
(5.1, 24.7, 7.0, 1.2, 3.4, 1.9, 15.8, 74.0, 410.0, 85.0, 12.5, 36.0, 'NV020', '24.100', N'Sông Đồng Nai'),
-- Đơn hàng 24.101
(8.0, 25.0, 7.5, 0.8, 2.6, 1.4, 14.5, 79.5, 470.0, 90.0, 13.0, 38.5, 'NV001', '24.101', N'Sông Đồng Nai'),
-- Đơn hàng 24.102
(3.8, 28.0, 6.8, 1.3, 3.8, 1.6, 18.5, 85.0, 490.0, 95.5, 14.2, 45.0, 'NV040', '24.102', N'Sông Đồng Nai'),
-- Đơn hàng 24.104
(6.7, 27.5, 6.9, 1.1, 3.6, 1.9, 16.8, 75.0, 430.0, 89.5, 12.3, 37.8, 'NV015','24.104', N'Sông Đồng Nai'),
-- Đơn hàng 24.105
(7.1, 25.8, 7.4, 1.2, 2.4, 1.5, 15.0, 78.0, 460.0, 91.0, 14.0, 42.2, 'NV008', '24.105', N'Sông Đồng Nai'),
-- Đơn hàng 24.106
(4.5, 24.5, 7.3, 0.9, 3.3, 1.6, 18.0, 86.0, 480.0, 94.0, 15.5, 43.5, 'NV011', '24.106', N'Sông Đồng Nai'),
-- Đơn hàng 24.107
(5.9, 26.7, 7.6, 0.7, 2.7, 1.3, 16.2, 82.0, 440.0, 87.0, 11.8, 39.0, 'NV012', '24.107', N'Sông Đồng Nai'),
-- Đơn hàng 24.108
(6.3, 29.0, 7.2, 1.4, 3.5, 1.8, 19.0, 90.0, 500.0, 98.0, 14.5, 46.5, 'NV023', '24.108', N'Sông Đồng Nai');