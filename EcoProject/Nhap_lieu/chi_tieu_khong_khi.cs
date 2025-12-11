using Guna.UI2.WinForms;
using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Windows.Forms;
using EcoProject.user_control;
using BLL;

namespace EcoProject.Nhap_lieu
{
    public partial class chi_tieu_khong_khi : Form
    {
        LichSu_BLL lich_su;
        QuanLyChiTieu_BLL quanLyChiTieu_BLL;

        public chi_tieu_khong_khi(string maDonHang, string viTriLayMau, bool isEdit)
        {
            InitializeComponent();
            lich_su = new LichSu_BLL();
            quanLyChiTieu_BLL = new QuanLyChiTieu_BLL();
            currentMaDH = maDonHang;
            currentViTriLayMau = viTriLayMau;
            edit = isEdit;

        }
        public string currentMaDH { get; set; }
        public string currentViTriLayMau { get; set; }
        public bool edit { get; set; }

        private bool ValidateInputs()
        {
            // Kiểm tra dữ liệu rỗng
            if (!ValidateIsNullOrEmpty(BoxPM2dot5) ||
                !ValidateIsNullOrEmpty(BoxCO) ||
                !ValidateIsNullOrEmpty(BoxNO2) ||
                !ValidateIsNullOrEmpty(TB_nhiet_do) ||
                !ValidateIsNullOrEmpty(TB_PM10) ||
                !ValidateIsNullOrEmpty(TB_SO2) ||
                !ValidateIsNullOrEmpty(BoxO3))
            {
                //errorMess.Text = "Vui lòng nhập đầy đủ dữ liệu!";
                //errorMess.Visible = true;

                return false;
            }

            // Kiểm tra giá trị từng TextBox
            if (
            !ValidateNumber(BoxPM2dot5, 0, 60, "PM2.5 phải nằm trong khoảng từ 0 đến 60 µg/Nm³!") ||
            !ValidateNumber(BoxCO, 0, 85000, "CO phải nằm trong khoảng từ 0 đến 85,000 µg/Nm³!") ||
            !ValidateNumber(BoxNO2, 0, 250, "NO₂ phải nằm trong khoảng từ 0 đến 250 µg/Nm³!") ||
            !ValidateNumber(TB_nhiet_do, 0, 80, "Nhiệt độ phải nằm trong khoảng từ 0 đến 80°C!") ||
            !ValidateNumber(TB_PM10, 0, 250, "PM10 phải nằm trong khoảng từ 0 đến 250 µg/Nm³!") ||
            !ValidateNumber(TB_SO2, 0, 400, "SO₂ phải nằm trong khoảng từ 0 đến 400 µg/Nm³!") ||
            !ValidateNumber(BoxO3, 0, 250, "O₃ phải nằm trong khoảng từ 0 đến 250 µg/Nm³!"))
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

        private bool QualifiedTest()
        {
            try
            {
                //    // Truy vấn dữ liệu thực tế từ bảng KhongKhi
                //    string queryNuocMat = @"
                //SELECT CO, SO2, O3, PM10, PM2dot5, NhietDo, NO2
                //FROM KhongKhi
                //WHERE MaDH = @MaDH AND ViTriLayMau = @ViTriLayMau ;";
                //    DataTable nuocMatTable = provider.ExecuteQuery(queryNuocMat, new object[] { currentMaDH, currentViTriLayMau });

                DataTable nuocMatTable = quanLyChiTieu_BLL.LayDuLieuKhongKhi(currentMaDH, currentViTriLayMau);

                if (nuocMatTable.Rows.Count == 0)
                {
                    throw new Exception("Không tìm thấy dữ liệu mẫu tương ứng trong cơ sở dữ liệu.");
                }

                // Lấy dữ liệu chuẩn từ các TextBox
                Dictionary<string, float> chiTieuTextBox = new Dictionary<string, float>
                {
                    { "CO", float.Parse(BoxCO.Text) },
                    { "SO2", float.Parse(TB_SO2.Text) },
                    { "O3", float.Parse(BoxO3.Text) },
                    { "PM10", float.Parse(TB_PM10.Text) },
                    { "PM2dot5", float.Parse(BoxPM2dot5.Text) },
                    { "NhietDo", float.Parse(TB_nhiet_do.Text) },
                    { "NO2", float.Parse(BoxNO2.Text)}
                };

                // Danh sách các chỉ tiêu cần kiểm tra
                string[] chiTieuList = { "CO", "SO2", "O3", "PM10", "PM2dot5", "NhietDo", "NO2"};

                // Lấy hàng dữ liệu đầu tiên từ bảng KhongKhi
                DataRow nuocMatRow = nuocMatTable.Rows[0];

                foreach (string chiTieu in chiTieuList)
                {
                    // Lấy giá trị thực tế từ cơ sở dữ liệu
                    float giaTriThucTe = nuocMatRow[chiTieu] != DBNull.Value ? Convert.ToSingle(nuocMatRow[chiTieu]) : 0f;

                    // Lấy giá trị chuẩn từ TextBox
                    float giaTriChuan = chiTieuTextBox[chiTieu];

                    // Tính chênh lệch phần trăm
                    float chenhlech = Math.Abs((giaTriThucTe - giaTriChuan) / giaTriChuan) * 100;

                    // Kiểm tra nếu chênh lệch vượt quá 5%
                    if (chenhlech > 5)
                    {
                        return false; // Không đạt chuẩn
                    }
                }

                return true; // Đạt chuẩn
            }
            catch (FormatException)
            {
                throw new Exception("Dữ liệu nhập vào không hợp lệ. Vui lòng kiểm tra lại các TextBox.");
            }
            catch (Exception ex)
            {
                throw new Exception($"Lỗi: {ex.Message}");
            }
        }

        private void savechange_Click(object sender, EventArgs e)
        {
            try
            {


            string nhanvien = SessionInfo.MaNV;
            if (!ValidateInputs())
           
            {
                //MessageBox.Show("Vui lòng nhập đầy đủ dữ liệu!", "Thông báo", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            if (!edit)
            {

                //string chiTieuChiTieuKKQuery = "INSERT INTO ChiTieuKK (ViTriLayMau, MaDH, MaNV, PM2dot5, CO, NO2, NhietDo, PM10, SO2, O3) VALUES ( @ViTriLayMau , @MaDH , @MaNV , @PM2dot5 , @CO , @NO2 , @NhietDo , @PM10 , @SO2 , @O3 )";
                //int result = provider.ExecuteNonQuery(chiTieuChiTieuKKQuery, new object[] { currentViTriLayMau, currentMaDH, nhanvien, BoxPM2dot5.Text, BoxCO.Text, BoxNO2.Text, TB_nhiet_do.Text, TB_PM10.Text, TB_SO2.Text, BoxO3.Text });

                this.quanLyChiTieu_BLL.ThemChiTieuKhongKhi(currentMaDH, currentViTriLayMau, nhanvien, float.Parse(BoxPM2dot5.Text), float.Parse(BoxCO.Text), float.Parse(BoxNO2.Text), float.Parse(TB_nhiet_do.Text), float.Parse(TB_PM10.Text), float.Parse(TB_SO2.Text), float.Parse(BoxO3.Text));
                MessageBox.Show("Dữ liệu đã được cập nhật thành công!", "Thông báo", MessageBoxButtons.OK, MessageBoxIcon.Information);

            }
            else
            {
                    if (this.lich_su.kiem_tra_mau(this.currentMaDH, this.currentViTriLayMau))
                    {
                        this.lich_su.them_lich_su_chi_tieu_khong_khi(SessionInfo.MaNV, this.currentMaDH, this.currentViTriLayMau);
                    }
                    this.quanLyChiTieu_BLL.CapNhatChiTieuKhongKhi(currentMaDH, currentViTriLayMau, float.Parse(BoxPM2dot5.Text), float.Parse(BoxCO.Text), float.Parse(BoxNO2.Text), float.Parse(TB_nhiet_do.Text), float.Parse(TB_PM10.Text), float.Parse(TB_SO2.Text), float.Parse(BoxO3.Text));
                //    string chiTieuChiTieuKKQuery = "UPDATE ChiTieuKK SET PM2dot5 = @PM2dot5 , CO = @CO , NO2 = @NO2 , NhietDo = @NhietDo , PM10 = @PM10 , SO2 = @SO2 , O3 = @O3 WHERE ViTriLayMau = @ViTriLayMau AND MaDH = @MaDH ";
                //int result = provider.ExecuteNonQuery(chiTieuChiTieuKKQuery, new object[] { BoxPM2dot5.Text, BoxCO.Text, BoxNO2.Text, TB_nhiet_do.Text, TB_PM10.Text, TB_SO2.Text, BoxO3.Text, currentViTriLayMau, currentMaDH });
            }

            if(QualifiedTest())
            {
                this.quanLyChiTieu_BLL.CapNhatKetQua(currentMaDH, currentViTriLayMau, true);
                //    string queryCapNhatTrangThai = "UPDATE Mau SET Ketqua = N'Đạt yêu cầu' WHERE MaDH = @MaDH and ViTriLayMau = @ViTriLayMau ";
                //int resultCapNhatTrangThai = provider.ExecuteNonQuery(queryCapNhatTrangThai, new object[] { currentMaDH, currentViTriLayMau });
            } else
            {
                this.quanLyChiTieu_BLL.CapNhatKetQua(currentMaDH, currentViTriLayMau, false);

                //    string queryCapNhatTrangThai = "UPDATE Mau SET Ketqua = N'Không đạt yêu cầu' WHERE MaDH = @MaDH and ViTriLayMau = @ViTriLayMau ";
                //int resultCapNhatTrangThai = provider.ExecuteNonQuery(queryCapNhatTrangThai, new object[] { currentMaDH, currentViTriLayMau });
            }

            uc_lab_analysis_management1 uc_lab_analysis_management1 = new uc_lab_analysis_management1();
            ((dashboard)this.ParentForm).ShowUserControlOnPanel(uc_lab_analysis_management1);
            }
            catch (Exception ex)
            {
                //MessageBox.Show(ex.Message, "Lỗi", MessageBoxButtons.OK, MessageBoxIcon.Error);
                errorMess.Text = ex.Message;
                errorMess.Visible = true;

            }
        }
        private void chi_tieu_khong_khi_Load(object sender, EventArgs e)
        {
            if (edit)
            {
                //string querySelectChiTieuKK = "SELECT ViTriLayMau, PM2dot5, CO, NO2, NhietDo, PM10, SO2, O3, MaNV, MaDH " +
                //                             "FROM ChiTieuKK " +
                //                             "WHERE ViTriLayMau = @ViTriLayMau AND MaDH = @MaDH ;";
                //DataTable ChiTieuKKResultTable = provider.ExecuteQuery(querySelectChiTieuKK, new object[] { currentViTriLayMau, currentMaDH });

                DataTable ChiTieuKKResultTable = quanLyChiTieu_BLL.LayChiTieuKhongKhi(currentMaDH, currentViTriLayMau);

                // Kiểm tra kết quả
                if (ChiTieuKKResultTable.Rows.Count > 0)
                {
                    foreach (DataRow row in ChiTieuKKResultTable.Rows)
                    {
                        string viTri = row["ViTriLayMau"].ToString();
                        string pm2dot5 = row["PM2dot5"].ToString();
                        string co = row["CO"].ToString();
                        string no2 = row["NO2"].ToString();
                        string nhietDo = row["NhietDo"].ToString();
                        string pm10 = row["PM10"].ToString();
                        string so2 = row["SO2"].ToString();
                        string o3 = row["O3"].ToString();
                        string maNV = row["MaNV"].ToString();
                        string maDH = row["MaDH"].ToString();

                        // Gán giá trị vào các TextBox

                        BoxPM2dot5.Text = pm2dot5;
                        BoxCO.Text = co;
                        BoxNO2.Text = no2;
                        TB_nhiet_do.Text = nhietDo;
                        TB_PM10.Text = pm10;
                        TB_SO2.Text = so2;
                        BoxO3.Text = o3;
                    }
                }
            }

        }
    }












    //public partial class chi_tieu_khong_khi : Form
    //{
    //    private readonly QuanLyChiTieu_BLL bll;

    //    public chi_tieu_khong_khi(string maDonHang, string viTriLayMau, bool isEdit)
    //    {
    //        InitializeComponent();
    //        bll = new QuanLyChiTieu_BLL();
    //        currentMaDH = maDonHang;
    //        currentViTriLayMau = viTriLayMau;
    //        edit = isEdit;
    //    }

    //    public string currentMaDH { get; set; }
    //    public string currentViTriLayMau { get; set; }
    //    public bool edit { get; set; }

    //    private void chi_tieu_khong_khi_Load(object sender, EventArgs e)
    //    {
    //        if (edit)
    //        {
    //            DataTable data = bll.LayChiTieuKhongKhi(currentMaDH, currentViTriLayMau);
    //            if (data.Rows.Count > 0)
    //            {
    //                DataRow row = data.Rows[0];
    //                BoxPM2dot5.Text = row["PM2dot5"].ToString();
    //                BoxCO.Text = row["CO"].ToString();
    //                BoxNO2.Text = row["NO2"].ToString();
    //                TB_nhiet_do.Text = row["NhietDo"].ToString();
    //                TB_PM10.Text = row["PM10"].ToString();
    //                TB_SO2.Text = row["SO2"].ToString();
    //                BoxO3.Text = row["O3"].ToString();
    //            }
    //        }
    //    }

    //    private void savechange_Click(object sender, EventArgs e)
    //    {
    //        if (!ValidateInputs())
    //            return;

    //        float pm2dot5 = float.Parse(BoxPM2dot5.Text);
    //        float co = float.Parse(BoxCO.Text);
    //        float no2 = float.Parse(BoxNO2.Text);
    //        float nhietDo = float.Parse(TB_nhiet_do.Text);
    //        float pm10 = float.Parse(TB_PM10.Text);
    //        float so2 = float.Parse(TB_SO2.Text);
    //        float o3 = float.Parse(BoxO3.Text);

    //        if (edit)
    //        {
    //            bll.CapNhatChiTieuKhongKhi(currentMaDH, currentViTriLayMau, pm2dot5, co, no2, nhietDo, pm10, so2, o3);
    //        }
    //        else
    //        {
    //            string nhanvien = SessionInfo.MaNV;
    //            bll.ThemChiTieuKhongKhi(currentMaDH, currentViTriLayMau, nhanvien, pm2dot5, co, no2, nhietDo, pm10, so2, o3);
    //        }

    //        MessageBox.Show("Cập nhật thành công!", "Thông báo", MessageBoxButtons.OK, MessageBoxIcon.Information);
    //    }
    //}
}
