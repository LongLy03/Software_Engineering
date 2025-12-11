using System;
using System.Collections.Generic;
using System.Data;
using System.Drawing;
using System.Windows.Forms;
using EcoProject.user_control;
using Guna.UI2.WinForms;
using BLL;

namespace EcoProject.Nhap_lieu
{

    public partial class chi_tieu_nuoc_mat : Form
    {
        LichSu_BLL lich_su;
        QuanLyChiTieu_BLL quanLyChiTieu_BLL;
        public chi_tieu_nuoc_mat(string maDonHang, string viTriLayMau, bool isEdit)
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
            if (!ValidateIsNullOrEmpty(BoxDO) ||
                !ValidateIsNullOrEmpty(BoxpH) ||
                !ValidateIsNullOrEmpty(BoxTDS) ||
                !ValidateIsNullOrEmpty(TB_nhiet_do)||
                !ValidateIsNullOrEmpty(TB_NH4) ||
                !ValidateIsNullOrEmpty(TB_NO3) ||
                !ValidateIsNullOrEmpty(TB_PO4) ||
                !ValidateIsNullOrEmpty(TB_tongN) ||
                !ValidateIsNullOrEmpty(TB_TSS) ||
                !ValidateIsNullOrEmpty(BoxCOD) ||
                !ValidateIsNullOrEmpty(BoxTOC) ||
                !ValidateIsNullOrEmpty(BoxtongP)
                )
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
            !ValidateNumber(TB_nhiet_do, 0, 80, "Nhiệt độ phải nằm trong khoảng từ 0 đến 80°C!") ||
            !ValidateNumber(TB_NH4, 0, 20, "NH₄⁺ phải nằm trong khoảng từ 0 đến 20 mg/L!") ||
            !ValidateNumber(TB_NO3, 0, 5, "NO₃⁻ phải nằm trong khoảng từ 0 đến 5 mg/L!") ||
            !ValidateNumber(TB_PO4, 0, 2, "PO₄³⁻ phải nằm trong khoảng từ 0 đến 2 mg/L!") ||
            !ValidateNumber(TB_tongN, 0, 20, "Tổng N phải nằm trong khoảng từ 0 đến 20 mg/L!") ||
            !ValidateNumber(TB_TSS, 0, 500, "TSS phải nằm trong khoảng từ 0 đến 500 mg/L!") ||
            !ValidateNumber(BoxCOD, 0, 100, "COD phải nằm trong khoảng từ 0 đến 100 mg/L!") ||
            !ValidateNumber(BoxTOC, 0, 100, "TOC phải nằm trong khoảng từ 0 đến 100 mg/L!") ||
            !ValidateNumber(BoxtongP, 0, 2, "Tổng P phải nằm trong khoảng từ 0 đến 2 mg/L!")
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

        private bool QualifiedTestNuocMat()
        {
            try
            {
                //        // Truy vấn dữ liệu thực tế từ bảng NuocMat
                //        string queryNuocMat = @"
                //SELECT TDS, NhietDo, pH, PO4, NH4, tongP, tongN, TOC, TSS, COD, DO, NO3
                //FROM NuocMat
                //WHERE MaDH = @MaDH AND ViTriLayMau = @ViTriLayMau ;";

                //        DataTable nuocMatTable = provider.ExecuteQuery(queryNuocMat, new object[] { currentMaDH, currentViTriLayMau });

                DataTable nuocMatTable = this.quanLyChiTieu_BLL.LayDuLieuNuocMat(currentMaDH, currentViTriLayMau);

                if (nuocMatTable.Rows.Count == 0)
                {
                    throw new Exception("Không tìm thấy dữ liệu mẫu tương ứng trong cơ sở dữ liệu.");
                }

                // Lấy dữ liệu chuẩn từ các TextBox
                Dictionary<string, float> chiTieuTextBox = new Dictionary<string, float>
        {
            { "TDS", float.Parse(BoxTDS.Text) },
            { "NhietDo", float.Parse(TB_nhiet_do.Text) },
            { "pH", float.Parse(BoxpH.Text) },
            { "PO4", float.Parse(TB_PO4.Text) },
            { "NH4", float.Parse(TB_NH4.Text) },
            { "tongP", float.Parse(BoxtongP.Text) },
            { "tongN", float.Parse(TB_tongN.Text) },
            { "TOC", float.Parse(BoxTOC.Text) },
            { "TSS", float.Parse(TB_TSS.Text) },
            { "COD", float.Parse(BoxCOD.Text) },
            { "DO", float.Parse(BoxDO.Text) },
            { "NO3", float.Parse(TB_NO3.Text) }
        };

                // Danh sách các chỉ tiêu cần kiểm tra
                string[] chiTieuList = { "TDS", "NhietDo", "pH", "PO4", "NH4", "tongP", "tongN", "TOC", "TSS", "COD", "DO", "NO3" };

                // Lấy hàng dữ liệu đầu tiên từ bảng NuocMat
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
            if (!ValidateInputs())
            {
                //MessageBox.Show("Vui lòng nhập đầy đủ dữ liệu!", "Thông báo", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;

            }
            if(!edit)
            {
                    this.quanLyChiTieu_BLL.CapNhatKetQua(currentMaDH, currentViTriLayMau, true);

                    this.quanLyChiTieu_BLL.ThemChiTieuNuocMat(currentMaDH, currentViTriLayMau, SessionInfo.MaNV, new Dictionary<string, float>
                    {
                        { "NH4", float.Parse(TB_NH4.Text) },
                        { "NO3", float.Parse(TB_NO3.Text) },
                        { "PO4", float.Parse(TB_PO4.Text) },
                        { "TongN", float.Parse(TB_tongN.Text) },
                        { "TSS", float.Parse(TB_TSS.Text) },
                        { "COD", float.Parse(BoxCOD.Text) },
                        { "TOC", float.Parse(BoxTOC.Text) },
                        { "TongP", float.Parse(BoxtongP.Text) },
                        { "DO", float.Parse(BoxDO.Text) },
                        { "pH", float.Parse(BoxpH.Text) },
                        { "TDS", float.Parse(BoxTDS.Text) },
                        { "NhietDo", float.Parse(TB_nhiet_do.Text) }
                    });
                //    //string queryCapNhatTrangThai = "UPDATE Mau SET Ketqua = N'Đạt yêu cầu' WHERE MaDH = @MaDH and ViTriLayMau = @ViTriLayMau ";
                //    //int resultCapNhatTrangThai = provider.ExecuteNonQuery(queryCapNhatTrangThai, new object[] { currentMaDH, currentViTriLayMau });
                //    //MessageBox.Show("Thêm dữ liệu thành công!", "Thông báo", MessageBoxButtons.OK, MessageBoxIcon.Information);
                //    string query = "INSERT INTO ChiTieuNuocMat (ViTriLayMau, MaDH, MaNV, NH4, NO3, PO4, TongN, TSS, COD, TOC, TongP, DO, pH, TDS, NhietDo) VALUES ( @ViTriLayMau , @MaDH , @MaNV , @NH4 , @NO3 , @PO4 , @TongN , @TSS , @COD , @TOC , @TongP , @DO , @pH , @TDS , @NhietDo )";
                //int result = provider.ExecuteNonQuery(query, new object[] {
                //    currentViTriLayMau,
                //    currentMaDH,
                //    SessionInfo.MaNV,
                //    TB_NH4.Text,
                //    TB_NO3.Text,
                //    TB_PO4.Text,
                //    TB_tongN.Text,
                //    TB_TSS.Text,
                //    BoxCOD.Text,
                //    BoxTOC.Text,
                //    BoxtongP.Text,
                //    BoxDO.Text,
                //    BoxpH.Text,
                //    BoxTDS.Text,
                //    TB_nhiet_do.Text
                //});
            } 
            else
            {
                if (this.lich_su.kiem_tra_mau(this.currentMaDH, this.currentViTriLayMau))
                {
                    this.lich_su.them_lich_su_chi_tieu_nuoc_mat(SessionInfo.MaNV, this.currentMaDH, this.currentViTriLayMau);
                }
                this.quanLyChiTieu_BLL.CapNhatChiTieuNuocMat(currentMaDH, currentViTriLayMau, new Dictionary<string, float>
                {
                    { "NH4", float.Parse(TB_NH4.Text) },
                    { "NO3", float.Parse(TB_NO3.Text) },
                    { "PO4", float.Parse(TB_PO4.Text) },
                    { "TongN", float.Parse(TB_tongN.Text) },
                    { "TSS", float.Parse(TB_TSS.Text) },
                    { "COD", float.Parse(BoxCOD.Text) },
                    { "TOC", float.Parse(BoxTOC.Text) },
                    { "TongP", float.Parse(BoxtongP.Text) },
                    { "DO", float.Parse(BoxDO.Text) },
                    { "pH", float.Parse(BoxpH.Text) },
                    { "TDS", float.Parse(BoxTDS.Text) },
                    { "NhietDo", float.Parse(TB_nhiet_do.Text) }
                });
                //    string query = "UPDATE ChiTieuNuocMat SET NH4 = @NH4 , NO3 = @NO3 , PO4 = @PO4 , TongN = @TongN , TSS = @TSS , COD = @COD , TOC = @TOC , TongP = @TongP , DO = @DO , pH = @pH , TDS = @TDS , NhietDo = @NhietDo WHERE ViTriLayMau = @ViTriLayMau AND MaDH = @MaDH ";
                //int result = provider.ExecuteNonQuery(query, new object[] { TB_NH4.Text, TB_NO3.Text, TB_PO4.Text, TB_tongN.Text, TB_TSS.Text, BoxCOD.Text, BoxTOC.Text, BoxtongP.Text, BoxDO.Text, BoxpH.Text, BoxTDS.Text, TB_nhiet_do.Text, currentViTriLayMau, currentMaDH });


            }
            if (QualifiedTestNuocMat())
            {
                    this.quanLyChiTieu_BLL.CapNhatKetQua(currentMaDH, currentViTriLayMau, true);
                //    string queryCapNhatTrangThai = "UPDATE Mau SET Ketqua = N'Đạt yêu cầu' WHERE MaDH = @MaDH and ViTriLayMau = @ViTriLayMau ";
                //int resultCapNhatTrangThai = provider.ExecuteNonQuery(queryCapNhatTrangThai, new object[] { currentMaDH, currentViTriLayMau });
            }
            else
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

        private void chi_tieu_nuoc_mat_Load(object sender, EventArgs e)
        {
            if (edit)
            {
                //string querySelectChiTieuNuocMat = "SELECT ViTriLayMau, NH4, NO3, PO4, TongN, TSS, COD, TOC, TongP, DO, pH, TDS, NhietDo, MaNV, MaDH " +
                //                            "FROM ChiTieuNuocMat " +
                //                            "WHERE ViTriLayMau = @ViTriLayMau AND MaDH = @MaDH ;";
                //DataTable ChiTieuNuocMatResultTable = provider.ExecuteQuery(querySelectChiTieuNuocMat, new object[] { currentViTriLayMau, currentMaDH});

                DataTable ChiTieuNuocMatResultTable = this.quanLyChiTieu_BLL.LayChiTieuNuocMat(currentMaDH, currentViTriLayMau);

                // Kiểm tra kết quả
                if (ChiTieuNuocMatResultTable.Rows.Count > 0)
                {
                    foreach (DataRow row in ChiTieuNuocMatResultTable.Rows)
                    {
                        string viTri = row["ViTriLayMau"].ToString();
                        string nh4 = row["NH4"].ToString();
                        string no3 = row["NO3"].ToString();
                        string po4 = row["PO4"].ToString();
                        string tongN = row["TongN"].ToString();
                        string tss = row["TSS"].ToString();
                        string cod = row["COD"].ToString();
                        string toc = row["TOC"].ToString();
                        string tongP = row["TongP"].ToString();
                        string doValue = row["DO"].ToString();
                        string ph = row["pH"].ToString();
                        string tds = row["TDS"].ToString();
                        string nhietDo = row["NhietDo"].ToString();
                        string maNV = row["MaNV"].ToString();
                        string maDH = row["MaDH"].ToString();

                        // Gán giá trị vào các TextBox

                        TB_NH4.Text = nh4;
                        TB_NO3.Text = no3;
                        TB_PO4.Text = po4;
                        TB_tongN.Text = tongN;
                        TB_TSS.Text = tss;
                        BoxCOD.Text = cod;
                        BoxTOC.Text = toc;
                        BoxtongP.Text = tongP;
                        BoxDO.Text = doValue;
                        BoxpH.Text = ph;
                        BoxTDS.Text = tds;
                        TB_nhiet_do.Text = nhietDo;
                    }
                }
            }

        }





    //    private QuanLyChiTieu_BLL chiTieuBLL = new QuanLyChiTieu_BLL();

    //    private void savechange_Click(object sender, EventArgs e)
    //    {
    //        Dictionary<string, float> chiTieu = new Dictionary<string, float>
    //{
    //    { "NH4", float.Parse(TB_NH4.Text) },
    //    { "NO3", float.Parse(TB_NO3.Text) },
    //    { "PO4", float.Parse(TB_PO4.Text) },
    //    { "TongN", float.Parse(TB_tongN.Text) },
    //    { "TSS", float.Parse(TB_TSS.Text) },
    //    { "COD", float.Parse(BoxCOD.Text) },
    //    { "TOC", float.Parse(BoxTOC.Text) },
    //    { "TongP", float.Parse(BoxtongP.Text) },
    //    { "DO", float.Parse(BoxDO.Text) },
    //    { "pH", float.Parse(BoxpH.Text) },
    //    { "TDS", float.Parse(BoxTDS.Text) },
    //    { "NhietDo", float.Parse(TB_nhiet_do.Text) }
    //};

    //        if (chiTieuBLL.ValidateChiTieu(chiTieu, out string errorMessage))
    //        {
    //            bool result = chiTieuBLL.LuuChiTieu(edit, currentMaDH, currentViTriLayMau, SessionInfo.MaNV, chiTieu);

    //            if (result)
    //            {
    //                DataTable nuocMatTable = chiTieuBLL.LayDuLieuNuocMat(currentMaDH, currentViTriLayMau);
    //                bool isQualified = chiTieuBLL.CompareChiTieu(nuocMatTable, chiTieu);
    //                chiTieuBLL.CapNhatKetQua(currentMaDH, currentViTriLayMau, isQualified);
    //            }
    //        }
    //        else
    //        {
    //            MessageBox.Show(errorMessage, "Lỗi", MessageBoxButtons.OK, MessageBoxIcon.Error);
    //        }
    //    }




    }
}
