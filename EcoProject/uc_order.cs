using EcoProject.DAO;
using Guna.UI2.WinForms;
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
using EcoProject.Nhap_lieu;

namespace EcoProject.user_control
{
    public partial class uc_order : UserControl
    {

        DataProvider dp = new DataProvider();
        public uc_order()
        {
            InitializeComponent();
        }

        private void Btn_TaoMoi(object sender, EventArgs e)
        {
            Add_Orders add_Orders = new Add_Orders();
            ((dashboard)this.ParentForm).ShowFormOnPanel(add_Orders);

            //Form parentForm = this.FindForm();
            //if (parentForm != null)
            //{
            //    parentForm.Hide();
            //    add_Orders.FormClosed += (s, args) => parentForm.Show();
            //    add_Orders.FormClosed += (s, args) => loadData();
            //}
            //add_Orders.Show();
        }

        private void loadData()
        {
            try
            {
                View.Rows.Clear();
                string query = "Select MaDH , TenCongTy, NgayTaoDH, HanTraHang from DonHang, KhachHang where DonHang.MaKH = KhachHang.MaKH and DonHang.NgayXuatPhieuTraHang is NUll";
                DataTable dt = new DataTable();
                dt = dp.ExecuteQuery(query);

                foreach (DataRow row in dt.Rows)
                {
                    int index = View.Rows.Add(); // Thêm một hàng mới và lấy chỉ số hàng
                    DataGridViewRow newRow = View.Rows[index];

                    // Gán giá trị cho các cột dựa trên chỉ số cột
                    newRow.Cells[0].Value = row["MaDH"];
                    newRow.Cells[1].Value = row["TenCongTy"];
                    newRow.Cells[2].Value = Convert.ToDateTime(row["NgayTaoDH"]).ToString("dd/MM/yyyy");
                    newRow.Cells[3].Value = Convert.ToDateTime(row["HanTraHang"]).ToString("dd/MM/yyyy");
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Không thể lấy thông tin đơn hàng! Chi tiết lỗi: {ex.Message}");
            }
        }

        private void tim_kiem_don_hang()
        {
            View.Rows.Clear();
            try
            {
                string query = "Select MaDH, TenCongTy, NgayTaoDH, HanTraHang from DonHang, KhachHang where DonHang.MaKH = KhachHang.MaKH and MaDH LIKE '%' + @madh + '%'";
                DataTable dt = new DataTable();
                dt = dp.ExecuteQuery(query, new object[] { tboxTimKiem.Text });
                foreach (DataRow row in dt.Rows)
                {
                    int index = View.Rows.Add(); // Thêm một hàng mới và lấy chỉ số hàng
                    DataGridViewRow newRow = View.Rows[index];

                    // Gán giá trị cho các cột dựa trên chỉ số cột
                    newRow.Cells[0].Value = row["MaDH"];
                    newRow.Cells[1].Value = row["TenCongTy"];
                    newRow.Cells[2].Value = Convert.ToDateTime(row["NgayTaoDH"]).ToString("dd/MM/yyyy");
                    newRow.Cells[3].Value = Convert.ToDateTime(row["HanTraHang"]).ToString("dd/MM/yyyy");
                }
            }
            catch (Exception ex) { MessageBox.Show($"Error: {ex.Message}"); }
        }

        private void uc_order_Load(object sender, EventArgs e)
        {
            loadData();
            load_data_processed();
        }

        private void tboxTimKiem_TextChanged(object sender, EventArgs e)
        {
            if (tboxTimKiem.Text != "")
            {
                tim_kiem_don_hang();
            }
            else
            {
                loadData();
            }
        }

        private string get_quy(string madh)
        {
            string quy = null;
            try
            {
                string query = "select Quy from DonHang where DonHang.MaDH = @madh";
                quy = dp.ExecuteScalar(query, new object[] { madh }).ToString();
            }
            catch { MessageBox.Show("Không thể lấy thông tin!"); }

            return quy;
        }

        private void View_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.ColumnIndex == 4 && e.RowIndex >= 0)
            {
                try
                {
                    string madh = View.CurrentRow.Cells[0].Value.ToString();
                    string tencongty = View.CurrentRow.Cells[1].Value.ToString();
                    string ngaytao = View.CurrentRow.Cells[2].Value.ToString();
                    string hantra = View.CurrentRow.Cells[3].Value.ToString();
                    string quy = get_quy(madh);
                    Update_content up = new Update_content(madh, hantra, ngaytao, tencongty, quy);
                    Form parentForm = this.FindForm();
                    if (parentForm != null)
                    {
                        parentForm.Hide();
                        up.FormClosed += (s, args) => parentForm.Show();
                        up.FormClosed += (s, args) => loadData();
                    }
                    up.Show();
                    up.BringToFront();
                }
                catch (Exception ex) { MessageBox.Show($"Error! {ex.Message}"); }
            }
            else if (e.ColumnIndex == 5 && e.RowIndex >= 0)
            {
                try
                {
                    dp.ExecuteNonQuery("delete from DonHang where DonHang.MaDH = @madh", new object[] { View.CurrentRow.Cells[0].Value.ToString() });
                    loadData();
                }
                catch { MessageBox.Show("Không thể xóa đơn hàng này!"); }
            }
        }

        private void load_data_processed()
        {
            try
            {
                ShowDanhSachDaXL.Rows.Clear();
                string query = "select KhachHang.MaKH, TenCongTy, NgayXuatPhieuTraHang from KhachHang, DonHang where (select COUNT(*) from Mau where Mau.MaDH = DonHang.MaDH) = (select COUNT(*) from Mau where Mau.MaDH = DonHang.MaDH and Mau.TrangThai = N'Đã hoàn thành') and KhachHang.MaKH = DonHang.MaKH and DonHang.NgayXuatPhieuTraHang is not null";
                DataTable dt = new DataTable();
                dt = dp.ExecuteQuery(query);
                foreach (DataRow row in dt.Rows)
                {
                    int index = ShowDanhSachDaXL.Rows.Add(); // Thêm một hàng mới và lấy chỉ số hàng
                    DataGridViewRow newRow = ShowDanhSachDaXL.Rows[index];

                    // Gán giá trị cho các cột dựa trên chỉ số cột
                    newRow.Cells[0].Value = row["MaKH"];
                    newRow.Cells[1].Value = row["TenCongTy"];
                    newRow.Cells[2].Value = Convert.ToDateTime(row["NgayXuatPhieuTraHang"]).ToString("dd/MM/yyyy");
                }
            }
            catch (Exception ex) { MessageBox.Show($"Error: {ex.Message}"); }

        }

        private void tbx_tim_kiem_cong_ty_TextChanged(object sender, EventArgs e)
        {
            if (tbx_tim_kiem_cong_ty.Text != "")
            {
                tim_kiem_cong_ty();
            }
            else
            {
                load_data_processed();
            }
        }

        private void tim_kiem_cong_ty()
        {
            try
            {
                ShowDanhSachDaXL.Rows.Clear();
                string query = "SELECT * " +
                               "FROM ( " +
                                    "SELECT KhachHang.MaKH, TenCongTy, NgayXuatPhieuTraHang " +
                                    "FROM KhachHang, DonHang " +
                                    "WHERE (SELECT COUNT(*) " +
                                            "FROM Mau " +
                                            "WHERE Mau.MaDH = DonHang.MaDH) = " +
                                                "(SELECT COUNT(*) FROM Mau " +
                                                "WHERE Mau.MaDH = DonHang.MaDH AND Mau.TrangThai = N'Đã hoàn thành') " +
                                                "AND KhachHang.MaKH = DonHang.MaKH) AS Result WHERE MaKH LIKE '%' + @makh + '%'";
                DataTable dt = dp.ExecuteQuery(query, new object[] { tbx_tim_kiem_cong_ty.Text });
                foreach (DataRow row in dt.Rows)
                {
                    int index = ShowDanhSachDaXL.Rows.Add(); // Thêm một hàng mới và lấy chỉ số hàng
                    DataGridViewRow newRow = ShowDanhSachDaXL.Rows[index];

                    // Gán giá trị cho các cột dựa trên chỉ số cột
                    newRow.Cells[0].Value = row["MaKH"];
                    newRow.Cells[1].Value = row["TenCongTy"];
                    newRow.Cells[2].Value = Convert.ToDateTime(row["NgayXuatPhieuTraHang"]).ToString("dd/MM/yyyy");
                }
            }
            catch (Exception ex) { MessageBox.Show(ex.Message); }
        }
    }
}
