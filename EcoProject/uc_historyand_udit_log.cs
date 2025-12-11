using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using EcoProject.DAO;

namespace EcoProject.user_control
{
    public partial class uc_historyand_udit_log : UserControl
    {
        DataProvider dp = new DataProvider();
        public uc_historyand_udit_log()
        {
            InitializeComponent();
        }

        private void TimKiem(object sender, EventArgs e)
        {
            if (timkiem.Text != "")
            {
                lay_du_lieu_tim_kiem();
            }
            else
            {
                lay_du_lieu();
            }
        }

        private void History_Load(object sender, EventArgs e)
        {
            lay_du_lieu();
        }

        private void lay_du_lieu()
        {
            try
            {
                dtgrid_lich_su.Rows.Clear();
                string lay_du_lieu = "select * from LichSu";
                DataTable dt = new DataTable();
                dt = dp.ExecuteQuery(lay_du_lieu);
                foreach (DataRow dr in dt.Rows)
                {
                    int index = dtgrid_lich_su.Rows.Add(); // Thêm một hàng mới và lấy chỉ số hàng
                    DataGridViewRow newRow = dtgrid_lich_su.Rows[index];

                    // Gán giá trị cho các cột dựa trên chỉ số cột
                    newRow.Cells[0].Value = dr["MaNV"];
                    newRow.Cells[0].ToolTipText = lay_ten_nhan_vien(dr["MaNV"].ToString());
                    newRow.Cells[1].Value = dr["MaDH"];
                    newRow.Cells[2].Value = Convert.ToDateTime(dr["ThoiGianChinhSua"]).ToString("yyyy/MM/dd HH:mm:ss.fff");
                }
            }
            catch { return; }
        }

        private void lay_du_lieu_tim_kiem()
        {
            try
            {
                dtgrid_lich_su.Rows.Clear();
                string tim_kiem = "select * from LichSu ";
                if (timkiem.Text != "")
                {
                    tim_kiem += $"where MaDH LIKE '%{timkiem.Text}%' ";
                }
                DataTable dt = new DataTable();
                dt = dp.ExecuteQuery(tim_kiem);
                foreach (DataRow dr in dt.Rows)
                {
                    int index = dtgrid_lich_su.Rows.Add(); // Thêm một hàng mới và lấy chỉ số hàng
                    DataGridViewRow newRow = dtgrid_lich_su.Rows[index];

                    // Gán giá trị cho các cột dựa trên chỉ số cột
                    newRow.Cells[0].Value = dr["MaNV"];
                    newRow.Cells[0].ToolTipText = lay_ten_nhan_vien(dr["MaNV"].ToString());
                    newRow.Cells[1].Value = dr["MaDH"];
                    newRow.Cells[2].Value = Convert.ToDateTime(dr["ThoiGianChinhSua"]).ToString("yyyy/MM/dd HH:mm:ss.fff");
                }
            }
            catch (Exception ex) { MessageBox.Show(ex.Message); }
        }

        private string lay_ten_nhan_vien(string manv)
        {
            try
            {
                string ten_nv = "select HoTen from NhanVien where MaNV = @manv";
                string ten = dp.ExecuteScalar(ten_nv, new object[] { manv }).ToString();
                return ten;
            }
            catch { return null; }
        }

        private void dtgrid_lich_su_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex > 0 && e.ColumnIndex == 3) 
            {
                try
                {
                    string manv = dtgrid_lich_su.CurrentRow.Cells[0].Value.ToString();
                    string madh = dtgrid_lich_su.CurrentRow.Cells[1].Value.ToString();
                    string thoigianStr = dtgrid_lich_su.CurrentRow.Cells[2].Value.ToString(); // Lấy giá trị thời gian từ cell

                    string lay_noi_dung = "select NoiDungChinhSua from LichSu where MaNV = @manv and MaDH = @madh and ThoiGianChinhSua = @thoigian";
                    string noidung = dp.ExecuteScalar(lay_noi_dung, new object[] { manv, madh, thoigianStr }).ToString();
                    MessageBox.Show(noidung);
                }
                catch (Exception ex) { MessageBox.Show(ex.Message); }
            }
        }
    }
}
