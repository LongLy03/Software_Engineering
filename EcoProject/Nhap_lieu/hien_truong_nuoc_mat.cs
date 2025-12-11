using System;
using System.Data;
using System.Drawing;
using System.Windows.Forms;
using EcoProject.user_control;
using Guna.UI2.WinForms;
using BLL;


namespace EcoProject.Nhap_lieu
{
    public partial class hien_truong_nuoc_mat : Form
    {
        LichSu_BLL lich_su;
        QuanLyHienTruong_BLL quanLyHienTruong_BLL = new QuanLyHienTruong_BLL();

        public hien_truong_nuoc_mat(string selectedLoaiMau, string selectedMaDonHang, bool IsEditMode, string currentViTriLayMau)
        {
            InitializeComponent();
            lich_su = new LichSu_BLL();
            quanLyHienTruong_BLL = new QuanLyHienTruong_BLL();
            loai_mau = selectedLoaiMau;
            maDonHang = selectedMaDonHang;
            edit = IsEditMode;
            viTri = currentViTriLayMau;
        }

        public string maDonHang { get; set; }
        public string loai_mau { get; set; }
        public bool edit { get; set; }
        public string viTri { get; set; }

        //private bool QualifiedTestNuocMat()
        //{
        //    try
        //    {
        //        // Truy vấn dữ liệu thực tế từ bảng NuocMat
        //        string queryNuocMat = @"
        //        SELECT TDS, NhietDo, pH , DO
        //        FROM NuocMat
        //        WHERE MaDH = @MaDH AND ViTriLayMau = @ViTriLayMau ;";

        //        DataTable nuocMatTable = provider.ExecuteQuery(queryNuocMat, new object[] { maDonHang, viTri });

        //        if (nuocMatTable.Rows.Count == 0)
        //        {
        //            throw new Exception("Không tìm thấy dữ liệu mẫu tương ứng trong cơ sở dữ liệu.");
        //        }

        //        // Lấy dữ liệu chuẩn từ các TextBox
        //        Dictionary<string, float> chiTieuTextBox = new Dictionary<string, float>
        //        {
        //            { "TDS", float.Parse(BoxTDS.Text) },
        //            { "NhietDo", float.Parse(TB_nhiet_do.Text) },
        //            { "pH", float.Parse(BoxpH.Text) },
        //            { "DO", float.Parse(BoxDO.Text) }
        //        };

        //        // Danh sách các chỉ tiêu cần kiểm tra
        //        string[] chiTieuList = { "TDS", "NhietDo", "pH", "DO" };

        //        // Lấy hàng dữ liệu đầu tiên từ bảng NuocMat
        //        DataRow nuocMatRow = nuocMatTable.Rows[0];

        //        foreach (string chiTieu in chiTieuList)
        //        {
        //            // Lấy giá trị thực tế từ cơ sở dữ liệu
        //            float giaTriThucTe = nuocMatRow[chiTieu] != DBNull.Value ? Convert.ToSingle(nuocMatRow[chiTieu]) : 0f;

        //            // Lấy giá trị chuẩn từ TextBox
        //            float giaTriChuan = chiTieuTextBox[chiTieu];

        //            // Tính chênh lệch phần trăm
        //            float chenhlech = Math.Abs((giaTriThucTe - giaTriChuan) / giaTriChuan) * 100;

        //            // Kiểm tra nếu chênh lệch vượt quá 5%
        //            if (chenhlech > 5)
        //            {
        //                return false; // Không đạt chuẩn
        //            }
        //        }

        //        return true; // Đạt chuẩn
        //    }
        //    catch (FormatException)
        //    {
        //        throw new Exception("Dữ liệu nhập vào không hợp lệ. Vui lòng kiểm tra lại các TextBox.");
        //    }
        //    catch (Exception ex)
        //    {
        //        throw new Exception($"Lỗi: {ex.Message}");
        //    }
        //}

        private bool ValidateInputs()
        {
            //string.IsNullOrEmpty(vi_tri_lay_mau.Text) || string.IsNullOrEmpty(BoxDO.Text) || string.IsNullOrEmpty(BoxpH.Text)
            //    || string.IsNullOrEmpty(BoxTDS.Text) || string.IsNullOrEmpty(TB_nhiet_do.Text)
            // Kiểm tra dữ liệu rỗng
            if (!ValidateIsNullOrEmpty(BoxDO) ||
                !ValidateIsNullOrEmpty(BoxpH) ||
                !ValidateIsNullOrEmpty(BoxTDS) ||
                !ValidateIsNullOrEmpty(TB_nhiet_do))
            {
                //errorMess.Text = "Vui lòng nhập đầy đủ dữ liệu!";
                //errorMess.Visible = true;

                return false;
            }

            // Kiểm tra giá trị từng TextBox
            if (
            !ValidateNumber(BoxDO, 0, 20, "DO phải nằm trong khoảng từ 0 đến 20 mg/L!") ||
            !ValidateNumber(BoxpH, 0, 14, "pH phải nằm trong khoảng từ 0 đến 14!") ||
            !ValidateNumber(BoxTDS, 0, 500, "TDS phải nằm trong khoảng từ 0 đến 500 mg/L!") ||
            !ValidateNumber(TB_nhiet_do, 0, 80, "Nhiệt độ phải nằm trong khoảng từ 0 đến 80°C!")


                )
            {
                return false;
            }

            // Nếu không có lỗi
            errorMess.Visible = false;
            return true;
        }

        private bool ValidateIsNullOrEmpty(Guna2TextBox textBox)
        {
            if (string.IsNullOrEmpty(textBox.Text))
            {
                errorMess.Text = "Vui lòng nhập đầy đủ các trường dữ liệu!";
                errorMess.Visible = true;
                textBox.Focus();
                textBox.BorderColor = Color.Red;
                return false;
            }
            // Đặt lại màu viền nếu hợp lệ
            textBox.BorderColor = Color.FromArgb(60, 202, 144);
            return true;
        }

        private bool ValidateNumber(Guna2TextBox textBox, float minValue, float maxValue, string errorMessage)
        {
            if (!float.TryParse(textBox.Text, out float value) || value < minValue || value > maxValue)
            {
                errorMess.Text = errorMessage;
                errorMess.Visible = true;
                textBox.Focus();
                textBox.BorderColor = Color.Red;
                return false;
            }

            // Đặt lại màu viền nếu hợp lệ
            textBox.BorderColor = Color.FromArgb(60, 202, 144);
            errorMess.Visible = false; // Ẩn thông báo lỗi nếu hợp lệ
            return true;
        }

        private void savechange_Click(object sender, EventArgs e)
        {
            try
            {


                //if (string.IsNullOrEmpty(vi_tri_lay_mau.Text) || string.IsNullOrEmpty(BoxDO.Text) || string.IsNullOrEmpty(BoxpH.Text) 
                //    || string.IsNullOrEmpty(BoxTDS.Text) || string.IsNullOrEmpty(TB_nhiet_do.Text))
                if (!ValidateInputs())
                {
                    //MessageBox.Show("Vui lòng nhập đầy đủ dữ liệu!", "Thông báo", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                    return;
                }

                string nhan_vien = SessionInfo.MaNV;

                if (!edit)
                {

                    // Trường hợp Thêm mới
                    //    string mauQuery = "INSERT INTO Mau (ViTriLayMau, MaDH, MaNV, LoaiMau, Trangthai) VALUES ( @ViTriLayMau , @MaDH , @MaNV , @LoaiMau , @Trangthai )";
                    //    int mauResult = provider.ExecuteNonQuery(mauQuery, new object[] {
                    //vi_tri_lay_mau.Text,
                    //maDonHang,
                    //nhan_vien,
                    //loai_mau,
                    //"Đang xử lý mẫu"
                    //});

                    //    string nuocMatQuery = "INSERT INTO NuocMat (ViTriLayMau, DO, pH, TDS, NhietDo, MaDH, MaNV) VALUES ( @ViTriLayMau , @DO , @pH , @TDS , @NhietDo , @MaDH , @MaNV )";
                    //    result = provider.ExecuteNonQuery(nuocMatQuery, new object[] {
                    //vi_tri_lay_mau.Text,
                    //BoxDO.Text,
                    //BoxpH.Text,
                    //BoxTDS.Text,
                    //TB_nhiet_do.Text,
                    //maDonHang,
                    //nhan_vien
                    //});




                    this.quanLyHienTruong_BLL.ThemMau(vi_tri_lay_mau.Text, maDonHang, nhan_vien, loai_mau);
                    this.quanLyHienTruong_BLL.ThemNuocMat(vi_tri_lay_mau.Text, maDonHang, nhan_vien, float.Parse(BoxDO.Text), float.Parse(BoxpH.Text), float.Parse(BoxTDS.Text), float.Parse(TB_nhiet_do.Text));

                    // Đóng form hiện tại và hiển thị lại form uc_lab_analysis_management1
                    uc_lab_analysis_management1 uc_lab_analysis_management1 = new uc_lab_analysis_management1();
                    ((dashboard)this.ParentForm).ShowUserControlOnPanel(uc_lab_analysis_management1);

                }
                else
                {
                    if (this.lich_su.kiem_tra_mau(this.maDonHang, this.viTri))
                    {
                        this.lich_su.them_lich_su_hien_truong_nuoc_mat(SessionInfo.MaNV, maDonHang, viTri);
                    }


                    //    string nuocMatUpdateQuery = "UPDATE NuocMat SET DO = @DO , pH = @pH , TDS = @TDS , NhietDo = @NhietDo , MaNV = @MaNV WHERE ViTriLayMau = @ViTriLayMau AND MaDH = @MaDH ";
                    //    result = provider.ExecuteNonQuery(nuocMatUpdateQuery, new object[] {
                    //    BoxDO.Text,
                    //    BoxpH.Text,
                    //    BoxTDS.Text,
                    //    TB_nhiet_do.Text,
                    //    nhan_vien,
                    //    vi_tri_lay_mau.Text,
                    //    maDonHang
                    //});
                    this.quanLyHienTruong_BLL.CapNhatNuocMat(vi_tri_lay_mau.Text, maDonHang, float.Parse(BoxDO.Text), float.Parse(BoxpH.Text), float.Parse(BoxTDS.Text), float.Parse(TB_nhiet_do.Text), nhan_vien);


                    phan_tich_nuoc_mat phan_tich_nm = new phan_tich_nuoc_mat(maDonHang, nhan_vien, viTri, edit);
                    ((dashboard)this.ParentForm).ShowFormOnPanel(phan_tich_nm);
                }
                //if (QualifiedTestNuocMat())
                //{
                //    string queryCapNhatTrangThai = "UPDATE Mau SET Ketqua = N'Đạt yêu cầu' WHERE MaDH = @MaDH and ViTriLayMau = @ViTriLayMau ";
                //    int resultCapNhatTrangThai = provider.ExecuteNonQuery(queryCapNhatTrangThai, new object[] { maDonHang, viTri });
                //}
                //else
                //{
                //    string queryCapNhatTrangThai = "UPDATE Mau SET Ketqua = N'Không đạt yêu cầu' WHERE MaDH = @MaDH and ViTriLayMau = @ViTriLayMau ";
                //    int resultCapNhatTrangThai = provider.ExecuteNonQuery(queryCapNhatTrangThai, new object[] { maDonHang, viTri });
                //}
                // Đóng form hiện tại và hiển thị lại form uc_lab_analysis_management1
                //uc_lab_analysis_management1 uc_lab_analysis_management1 = new uc_lab_analysis_management1();
                //((dashboard)this.ParentForm).ShowUserControlOnPanel(uc_lab_analysis_management1);
            }
            catch (Exception ex)
            {
                errorMess.Text = ex.Message;
                errorMess.Visible = true;
            }

        }

        private void hien_truong_nuoc_mat_Load(object sender, EventArgs e)
        {
            if (edit)
            {

                //// Lấy dữ liệu từ bảng NuocMat
                //string querySelectNuocMat = "SELECT ViTriLayMau, DO, pH, TDS, NhietDo, MaNV, MaDH " +
                //            "FROM NuocMat " +
                //            "WHERE ViTriLayMau = @ViTriLayMau AND MaDH = @MaDH ;";
                //DataTable NuocMatResultTable = provider.ExecuteQuery(querySelectNuocMat, new object[] { viTri, maDonHang });

                DataTable NuocMatResultTable = this.quanLyHienTruong_BLL.LayDuLieuNuocMat(maDonHang, viTri);

                // Kiểm tra kết quả
                if (NuocMatResultTable.Rows.Count > 0)
                {
                    foreach (DataRow row in NuocMatResultTable.Rows)
                    {
                        string viTri = row["ViTriLayMau"].ToString();
                        string DO = row["DO"].ToString();
                        string pH = row["pH"].ToString();
                        string TDS = row["TDS"].ToString();
                        string nhietDo = row["NhietDo"].ToString();
                        string maNV = row["MaNV"].ToString();
                        string maDH = row["MaDH"].ToString();

                        vi_tri_lay_mau.Text = viTri;
                        vi_tri_lay_mau.Enabled = false;
                        BoxpH.Text = pH;
                        BoxTDS.Text = TDS;
                        BoxDO.Text = DO;
                        TB_nhiet_do.Text = nhietDo;
                    }
                }

                //// Lấy dữ liệu từ bảng ChiTieuNuocMat
                //string querySelectChiTieu = @"
                //SELECT TDS, NhietDo, pH, DO 
                //FROM ChiTieuNuocMat 
                //WHERE ViTriLayMau = @ViTriLayMau AND MaDH = @MaDH ;";
                //DataTable chiTieuResultTable = provider.ExecuteQuery(querySelectChiTieu, new object[] { viTri, maDonHang });

                DataTable chiTieuResultTable = this.quanLyHienTruong_BLL.LayChiTieuNuocMat(maDonHang, viTri);

                // Kiểm tra kết quả
                if (NuocMatResultTable.Rows.Count > 0 && chiTieuResultTable.Rows.Count > 0)
                {
                    DataRow nuocMatRow = NuocMatResultTable.Rows[0];
                    DataRow chiTieuRow = chiTieuResultTable.Rows[0];

                    // Lấy dữ liệu từ bảng NuocMat
                    float doValue = float.Parse(nuocMatRow["DO"].ToString());
                    float phValue = float.Parse(nuocMatRow["pH"].ToString());
                    float tdsValue = float.Parse(nuocMatRow["TDS"].ToString());
                    float nhietDoValue = float.Parse(nuocMatRow["NhietDo"].ToString());

                    // Lấy dữ liệu từ bảng ChiTieuNuocMat
                    float chiTieuDO = float.Parse(chiTieuRow["DO"].ToString());
                    float chiTieupH = float.Parse(chiTieuRow["pH"].ToString());
                    float chiTieuTDS = float.Parse(chiTieuRow["TDS"].ToString());
                    float chiTieuNhietDo = float.Parse(chiTieuRow["NhietDo"].ToString());

                    // So sánh và cập nhật label
                    vuotDo.Text = CompareValue(doValue, chiTieuDO, "DO");
                    vuotDo.Visible = true;
                    vuotph.Text = CompareValue(phValue, chiTieupH, "pH");
                    vuotph.Visible = true;
                    vuotTds.Text = CompareValue(tdsValue, chiTieuTDS, "TDS");
                    vuotTds.Visible = true;
                    vuotNd.Text = CompareValue(nhietDoValue, chiTieuNhietDo, "Nhiệt độ");
                    vuotNd.Visible = true;
                }
            }
        }

        // Hàm so sánh và trả về kết quả vượt ngưỡng
        private string CompareValue(float actualValue, float thresholdValue, string chiTieuName)
        {
            if (actualValue > thresholdValue)
            {
                // Tính phần trăm vượt ngưỡng
                float vuotPhanTram = ((actualValue - thresholdValue) / thresholdValue) * 100;
                if (vuotPhanTram > 5)
                {
                    return $"Vượt ngưỡng {vuotPhanTram:F2}% ({actualValue} > {thresholdValue})";
                }
                else
                {
                    return ""; // Không cần thông báo nếu vượt ngưỡng không quá 5%
                }
            }
            else if (actualValue < thresholdValue)
            {
                // Tính phần trăm thấp hơn ngưỡng
                float thapPhanTram = ((thresholdValue - actualValue) / thresholdValue) * 100;
                if (thapPhanTram > 5)
                {
                    return $"Thấp ngưỡng {thapPhanTram:F2}% ({actualValue} < {thresholdValue})";
                }
                else
                {
                    return ""; // Không cần thông báo nếu thấp ngưỡng không quá 5%
                }
            }
            else
            {
                // Giá trị thực tế bằng ngưỡng, không cần thông báo gì
                return "";
            }
        }


        private void vuotNd_Click(object sender, EventArgs e)
        {

        }









        //private QuanLyHienTruong_BLL hienTruongBll = new QuanLyHienTruong_BLL();

        //public hien_truong_nuoc_mat(string selectedLoaiMau, string selectedMaDonHang, bool IsEditMode, string currentViTriLayMau)
        //{
        //    InitializeComponent();
        //    loai_mau = selectedLoaiMau;
        //    maDonHang = selectedMaDonHang;
        //    edit = IsEditMode;
        //    viTri = currentViTriLayMau;
        //}

        //public string maDonHang { get; set; }
        //public string loai_mau { get; set; }
        //public bool edit { get; set; }
        //public string viTri { get; set; }

        //private void hien_truong_nuoc_mat_Load(object sender, EventArgs e)
        //{
        //    if (edit)
        //    {
        //        DataTable data = hienTruongBll.LayDuLieuNuocMat(maDonHang, viTri);
        //        if (data.Rows.Count > 0)
        //        {
        //            BoxDO.Text = data.Rows[0]["DO"].ToString();
        //            BoxpH.Text = data.Rows[0]["pH"].ToString();
        //            BoxTDS.Text = data.Rows[0]["TDS"].ToString();
        //            TB_nhiet_do.Text = data.Rows[0]["NhietDo"].ToString();
        //        }
        //    }
        //}

        //private void savechange_Click(object sender, EventArgs e)
        //{
        //    if (!ValidateInputs())
        //        return;

        //    bool result;
        //    if (!edit)
        //    {
        //        result = hienTruongBll.ThemNuocMat(viTri, maDonHang, SessionInfo.MaNV,
        //            float.Parse(BoxDO.Text), float.Parse(BoxpH.Text), float.Parse(BoxTDS.Text), float.Parse(TB_nhiet_do.Text));
        //    }
        //    else
        //    {
        //        result = hienTruongBll.CapNhatNuocMat(viTri, maDonHang,
        //            float.Parse(BoxDO.Text), float.Parse(BoxpH.Text), float.Parse(BoxTDS.Text), float.Parse(TB_nhiet_do.Text), SessionInfo.MaNV);
        //    }

        //    if (result)
        //        MessageBox.Show("Dữ liệu đã được lưu thành công!", "Thông báo", MessageBoxButtons.OK, MessageBoxIcon.Information);
        //    else
        //        MessageBox.Show("Lưu dữ liệu thất bại!", "Thông báo", MessageBoxButtons.OK, MessageBoxIcon.Error);
        //}



    }
}
