namespace EcoProject
{
    partial class Add_Orders
    {
        /// <summary>
        /// Required designer variable.
        /// </summary>
        private System.ComponentModel.IContainer components = null;

        /// <summary>
        /// Clean up any resources being used.
        /// </summary>
        /// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }
            base.Dispose(disposing);
        }

        #region Windows Form Designer generated code

        /// <summary>
        /// Required method for Designer support - do not modify
        /// the contents of this method with the code editor.
        /// </summary>
        private void InitializeComponent()
        {
            this.components = new System.ComponentModel.Container();
            System.ComponentModel.ComponentResourceManager resources = new System.ComponentModel.ComponentResourceManager(typeof(Add_Orders));
            this.panelOrder = new Guna.UI2.WinForms.Guna2Panel();
            this.lbl_error_khach_hang = new System.Windows.Forms.Label();
            this.lbl_error_lack_of_inf = new System.Windows.Forms.Label();
            this.lbl_error_ngaytra = new System.Windows.Forms.Label();
            this.quy = new Guna.UI2.WinForms.Guna2ComboBox();
            this.traketqua = new System.Windows.Forms.DateTimePicker();
            this.ngaydathang = new System.Windows.Forms.DateTimePicker();
            this.themdonhang = new Guna.UI2.WinForms.Guna2Button();
            this.tenkhachhang = new Guna.UI2.WinForms.Guna2TextBox();
            this.guna2HtmlLabel3 = new Guna.UI2.WinForms.Guna2HtmlLabel();
            this.guna2HtmlLabel7 = new Guna.UI2.WinForms.Guna2HtmlLabel();
            this.label_quy = new Guna.UI2.WinForms.Guna2HtmlLabel();
            this.guna2HtmlLabel2 = new Guna.UI2.WinForms.Guna2HtmlLabel();
            this.guna2HtmlLabel1 = new Guna.UI2.WinForms.Guna2HtmlLabel();
            this.guna2HtmlLabel9 = new Guna.UI2.WinForms.Guna2HtmlLabel();
            this.guna2Panel2 = new Guna.UI2.WinForms.Guna2Panel();
            this.guna2HtmlLabel8 = new Guna.UI2.WinForms.Guna2HtmlLabel();
            this.guna2Elipse1 = new Guna.UI2.WinForms.Guna2Elipse(this.components);
            this.btn_quay_lai = new Guna.UI2.WinForms.Guna2CircleButton();
            this.panelOrder.SuspendLayout();
            this.guna2Panel2.SuspendLayout();
            this.SuspendLayout();
            // 
            // panelOrder
            // 
            this.panelOrder.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
            | System.Windows.Forms.AnchorStyles.Left) 
            | System.Windows.Forms.AnchorStyles.Right)));
            this.panelOrder.BackColor = System.Drawing.Color.White;
            this.panelOrder.Controls.Add(this.lbl_error_khach_hang);
            this.panelOrder.Controls.Add(this.lbl_error_lack_of_inf);
            this.panelOrder.Controls.Add(this.lbl_error_ngaytra);
            this.panelOrder.Controls.Add(this.quy);
            this.panelOrder.Controls.Add(this.traketqua);
            this.panelOrder.Controls.Add(this.ngaydathang);
            this.panelOrder.Controls.Add(this.themdonhang);
            this.panelOrder.Controls.Add(this.tenkhachhang);
            this.panelOrder.Controls.Add(this.guna2HtmlLabel3);
            this.panelOrder.Controls.Add(this.guna2HtmlLabel7);
            this.panelOrder.Controls.Add(this.label_quy);
            this.panelOrder.Controls.Add(this.guna2HtmlLabel2);
            this.panelOrder.Controls.Add(this.guna2HtmlLabel1);
            this.panelOrder.Location = new System.Drawing.Point(12, 49);
            this.panelOrder.Margin = new System.Windows.Forms.Padding(3, 2, 3, 2);
            this.panelOrder.Name = "panelOrder";
            this.panelOrder.Size = new System.Drawing.Size(1134, 544);
            this.panelOrder.TabIndex = 10;
            // 
            // lbl_error_khach_hang
            // 
            this.lbl_error_khach_hang.AutoSize = true;
            this.lbl_error_khach_hang.Font = new System.Drawing.Font("Times New Roman", 9F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.lbl_error_khach_hang.ForeColor = System.Drawing.Color.Red;
            this.lbl_error_khach_hang.Location = new System.Drawing.Point(16, 156);
            this.lbl_error_khach_hang.Name = "lbl_error_khach_hang";
            this.lbl_error_khach_hang.Size = new System.Drawing.Size(207, 17);
            this.lbl_error_khach_hang.TabIndex = 9;
            this.lbl_error_khach_hang.Text = "Tên khách hàng không tồn tại!";
            this.lbl_error_khach_hang.Visible = false;
            // 
            // lbl_error_lack_of_inf
            // 
            this.lbl_error_lack_of_inf.AutoSize = true;
            this.lbl_error_lack_of_inf.Font = new System.Drawing.Font("Times New Roman", 13.8F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.lbl_error_lack_of_inf.ForeColor = System.Drawing.Color.Red;
            this.lbl_error_lack_of_inf.Location = new System.Drawing.Point(387, 380);
            this.lbl_error_lack_of_inf.Name = "lbl_error_lack_of_inf";
            this.lbl_error_lack_of_inf.Size = new System.Drawing.Size(366, 25);
            this.lbl_error_lack_of_inf.TabIndex = 8;
            this.lbl_error_lack_of_inf.Text = "Vui lòng cung cấp đầy đủ thông tin!";
            this.lbl_error_lack_of_inf.Visible = false;
            // 
            // lbl_error_ngaytra
            // 
            this.lbl_error_ngaytra.AutoSize = true;
            this.lbl_error_ngaytra.Font = new System.Drawing.Font("Times New Roman", 9F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.lbl_error_ngaytra.ForeColor = System.Drawing.Color.Red;
            this.lbl_error_ngaytra.Location = new System.Drawing.Point(651, 156);
            this.lbl_error_ngaytra.Name = "lbl_error_ngaytra";
            this.lbl_error_ngaytra.Size = new System.Drawing.Size(454, 17);
            this.lbl_error_ngaytra.TabIndex = 7;
            this.lbl_error_ngaytra.Text = "Ngày trả kết quả phải nằm trong khoảng thời gian từ 10 đến 15 ngày!";
            this.lbl_error_ngaytra.Visible = false;
            // 
            // quy
            // 
            this.quy.AutoRoundedCorners = true;
            this.quy.BackColor = System.Drawing.Color.Transparent;
            this.quy.BorderColor = System.Drawing.Color.Chartreuse;
            this.quy.BorderRadius = 17;
            this.quy.DrawMode = System.Windows.Forms.DrawMode.OwnerDrawFixed;
            this.quy.DropDownStyle = System.Windows.Forms.ComboBoxStyle.DropDownList;
            this.quy.FocusedColor = System.Drawing.Color.FromArgb(((int)(((byte)(94)))), ((int)(((byte)(148)))), ((int)(((byte)(255)))));
            this.quy.FocusedState.BorderColor = System.Drawing.Color.FromArgb(((int)(((byte)(94)))), ((int)(((byte)(148)))), ((int)(((byte)(255)))));
            this.quy.Font = new System.Drawing.Font("Segoe UI", 10F);
            this.quy.ForeColor = System.Drawing.Color.FromArgb(((int)(((byte)(68)))), ((int)(((byte)(88)))), ((int)(((byte)(112)))));
            this.quy.ItemHeight = 30;
            this.quy.Items.AddRange(new object[] {
            "1",
            "2",
            "3",
            "4"});
            this.quy.Location = new System.Drawing.Point(19, 230);
            this.quy.Name = "quy";
            this.quy.Size = new System.Drawing.Size(454, 36);
            this.quy.TabIndex = 2;
            // 
            // traketqua
            // 
            this.traketqua.Location = new System.Drawing.Point(654, 117);
            this.traketqua.Name = "traketqua";
            this.traketqua.Size = new System.Drawing.Size(344, 22);
            this.traketqua.TabIndex = 4;
            this.traketqua.Value = new System.DateTime(2024, 11, 11, 0, 0, 0, 0);
            // 
            // ngaydathang
            // 
            this.ngaydathang.Location = new System.Drawing.Point(654, 242);
            this.ngaydathang.Name = "ngaydathang";
            this.ngaydathang.Size = new System.Drawing.Size(340, 22);
            this.ngaydathang.TabIndex = 5;
            this.ngaydathang.Value = new System.DateTime(2024, 11, 12, 0, 0, 0, 0);
            // 
            // themdonhang
            // 
            this.themdonhang.Animated = true;
            this.themdonhang.AutoRoundedCorners = true;
            this.themdonhang.BackColor = System.Drawing.Color.Transparent;
            this.themdonhang.BorderRadius = 17;
            this.themdonhang.DisabledState.BorderColor = System.Drawing.Color.DarkGray;
            this.themdonhang.DisabledState.CustomBorderColor = System.Drawing.Color.DarkGray;
            this.themdonhang.DisabledState.FillColor = System.Drawing.Color.FromArgb(((int)(((byte)(169)))), ((int)(((byte)(169)))), ((int)(((byte)(169)))));
            this.themdonhang.DisabledState.ForeColor = System.Drawing.Color.FromArgb(((int)(((byte)(141)))), ((int)(((byte)(141)))), ((int)(((byte)(141)))));
            this.themdonhang.FillColor = System.Drawing.Color.FromArgb(((int)(((byte)(41)))), ((int)(((byte)(167)))), ((int)(((byte)(67)))));
            this.themdonhang.Font = new System.Drawing.Font("Segoe UI", 9F);
            this.themdonhang.ForeColor = System.Drawing.Color.White;
            this.themdonhang.IndicateFocus = true;
            this.themdonhang.Location = new System.Drawing.Point(422, 474);
            this.themdonhang.Margin = new System.Windows.Forms.Padding(3, 2, 3, 2);
            this.themdonhang.Name = "themdonhang";
            this.themdonhang.Size = new System.Drawing.Size(295, 36);
            this.themdonhang.TabIndex = 6;
            this.themdonhang.Text = "Thêm Đơn Hàng";
            this.themdonhang.UseTransparentBackground = true;
            this.themdonhang.Click += new System.EventHandler(this.ThemDonHang);
            // 
            // tenkhachhang
            // 
            this.tenkhachhang.Animated = true;
            this.tenkhachhang.AutoRoundedCorners = true;
            this.tenkhachhang.BorderColor = System.Drawing.Color.Chartreuse;
            this.tenkhachhang.BorderRadius = 13;
            this.tenkhachhang.Cursor = System.Windows.Forms.Cursors.IBeam;
            this.tenkhachhang.DefaultText = "";
            this.tenkhachhang.DisabledState.BorderColor = System.Drawing.Color.FromArgb(((int)(((byte)(208)))), ((int)(((byte)(208)))), ((int)(((byte)(208)))));
            this.tenkhachhang.DisabledState.FillColor = System.Drawing.Color.FromArgb(((int)(((byte)(226)))), ((int)(((byte)(226)))), ((int)(((byte)(226)))));
            this.tenkhachhang.DisabledState.ForeColor = System.Drawing.Color.FromArgb(((int)(((byte)(138)))), ((int)(((byte)(138)))), ((int)(((byte)(138)))));
            this.tenkhachhang.DisabledState.PlaceholderForeColor = System.Drawing.Color.FromArgb(((int)(((byte)(138)))), ((int)(((byte)(138)))), ((int)(((byte)(138)))));
            this.tenkhachhang.FocusedState.BorderColor = System.Drawing.Color.FromArgb(((int)(((byte)(94)))), ((int)(((byte)(148)))), ((int)(((byte)(255)))));
            this.tenkhachhang.Font = new System.Drawing.Font("Segoe UI", 9F);
            this.tenkhachhang.HoverState.BorderColor = System.Drawing.Color.FromArgb(((int)(((byte)(94)))), ((int)(((byte)(148)))), ((int)(((byte)(255)))));
            this.tenkhachhang.Location = new System.Drawing.Point(15, 111);
            this.tenkhachhang.Margin = new System.Windows.Forms.Padding(4);
            this.tenkhachhang.Name = "tenkhachhang";
            this.tenkhachhang.PasswordChar = '\0';
            this.tenkhachhang.PlaceholderText = "";
            this.tenkhachhang.SelectedText = "";
            this.tenkhachhang.Size = new System.Drawing.Size(458, 29);
            this.tenkhachhang.TabIndex = 0;
            // 
            // guna2HtmlLabel3
            // 
            this.guna2HtmlLabel3.AutoSize = false;
            this.guna2HtmlLabel3.BackColor = System.Drawing.Color.Transparent;
            this.guna2HtmlLabel3.Font = new System.Drawing.Font("Microsoft Sans Serif", 9F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.guna2HtmlLabel3.Location = new System.Drawing.Point(654, 190);
            this.guna2HtmlLabel3.Margin = new System.Windows.Forms.Padding(3, 2, 3, 2);
            this.guna2HtmlLabel3.Name = "guna2HtmlLabel3";
            this.guna2HtmlLabel3.Size = new System.Drawing.Size(426, 47);
            this.guna2HtmlLabel3.TabIndex = 3;
            this.guna2HtmlLabel3.Text = "Ngày Đặt Hàng";
            // 
            // guna2HtmlLabel7
            // 
            this.guna2HtmlLabel7.AutoSize = false;
            this.guna2HtmlLabel7.BackColor = System.Drawing.Color.Transparent;
            this.guna2HtmlLabel7.Font = new System.Drawing.Font("Microsoft Sans Serif", 9F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.guna2HtmlLabel7.Location = new System.Drawing.Point(654, 68);
            this.guna2HtmlLabel7.Margin = new System.Windows.Forms.Padding(3, 2, 3, 2);
            this.guna2HtmlLabel7.Name = "guna2HtmlLabel7";
            this.guna2HtmlLabel7.Size = new System.Drawing.Size(430, 37);
            this.guna2HtmlLabel7.TabIndex = 2;
            this.guna2HtmlLabel7.Text = "Ngày Trả Kết Quả";
            // 
            // label_quy
            // 
            this.label_quy.AutoSize = false;
            this.label_quy.BackColor = System.Drawing.Color.Transparent;
            this.label_quy.Font = new System.Drawing.Font("Microsoft Sans Serif", 9F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.label_quy.Location = new System.Drawing.Point(19, 190);
            this.label_quy.Margin = new System.Windows.Forms.Padding(3, 2, 3, 2);
            this.label_quy.Name = "label_quy";
            this.label_quy.Size = new System.Drawing.Size(281, 35);
            this.label_quy.TabIndex = 2;
            this.label_quy.Text = "Quý";
            // 
            // guna2HtmlLabel2
            // 
            this.guna2HtmlLabel2.AutoSize = false;
            this.guna2HtmlLabel2.BackColor = System.Drawing.Color.Transparent;
            this.guna2HtmlLabel2.Font = new System.Drawing.Font("Microsoft Sans Serif", 9F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.guna2HtmlLabel2.Location = new System.Drawing.Point(15, 68);
            this.guna2HtmlLabel2.Margin = new System.Windows.Forms.Padding(3, 2, 3, 2);
            this.guna2HtmlLabel2.Name = "guna2HtmlLabel2";
            this.guna2HtmlLabel2.Size = new System.Drawing.Size(426, 37);
            this.guna2HtmlLabel2.TabIndex = 2;
            this.guna2HtmlLabel2.Text = "Tên Khách Hàng";
            // 
            // guna2HtmlLabel1
            // 
            this.guna2HtmlLabel1.AutoSize = false;
            this.guna2HtmlLabel1.BackColor = System.Drawing.Color.Transparent;
            this.guna2HtmlLabel1.Font = new System.Drawing.Font("Microsoft Sans Serif", 13F, System.Drawing.FontStyle.Bold, System.Drawing.GraphicsUnit.Point, ((byte)(0)));
            this.guna2HtmlLabel1.Location = new System.Drawing.Point(19, 14);
            this.guna2HtmlLabel1.Margin = new System.Windows.Forms.Padding(3, 2, 3, 2);
            this.guna2HtmlLabel1.Name = "guna2HtmlLabel1";
            this.guna2HtmlLabel1.Size = new System.Drawing.Size(580, 45);
            this.guna2HtmlLabel1.TabIndex = 1;
            this.guna2HtmlLabel1.Text = "Nhập Thông Tin Đơn Hàng";
            // 
            // guna2HtmlLabel9
            // 
            this.guna2HtmlLabel9.BackColor = System.Drawing.Color.Transparent;
            this.guna2HtmlLabel9.Location = new System.Drawing.Point(0, 0);
            this.guna2HtmlLabel9.Name = "guna2HtmlLabel9";
            this.guna2HtmlLabel9.Size = new System.Drawing.Size(3, 2);
            this.guna2HtmlLabel9.TabIndex = 1;
            this.guna2HtmlLabel9.Text = null;
            // 
            // guna2Panel2
            // 
            this.guna2Panel2.Anchor = ((System.Windows.Forms.AnchorStyles)((((System.Windows.Forms.AnchorStyles.Top | System.Windows.Forms.AnchorStyles.Bottom) 
            | System.Windows.Forms.AnchorStyles.Left) 
            | System.Windows.Forms.AnchorStyles.Right)));
            this.guna2Panel2.BackColor = System.Drawing.Color.White;
            this.guna2Panel2.Controls.Add(this.guna2HtmlLabel8);
            this.guna2Panel2.Controls.Add(this.guna2HtmlLabel9);
            this.guna2Panel2.Location = new System.Drawing.Point(212, 47);
            this.guna2Panel2.Margin = new System.Windows.Forms.Padding(3, 2, 3, 2);
            this.guna2Panel2.Name = "guna2Panel2";
            this.guna2Panel2.Size = new System.Drawing.Size(795, 0);
            this.guna2Panel2.TabIndex = 11;
            // 
            // guna2HtmlLabel8
            // 
            this.guna2HtmlLabel8.BackColor = System.Drawing.Color.Transparent;
            this.guna2HtmlLabel8.Location = new System.Drawing.Point(0, 0);
            this.guna2HtmlLabel8.Name = "guna2HtmlLabel8";
            this.guna2HtmlLabel8.Size = new System.Drawing.Size(3, 2);
            this.guna2HtmlLabel8.TabIndex = 0;
            this.guna2HtmlLabel8.Text = null;
            // 
            // guna2Elipse1
            // 
            this.guna2Elipse1.BorderRadius = 18;
            // 
            // btn_quay_lai
            // 
            this.btn_quay_lai.Animated = true;
            this.btn_quay_lai.BackColor = System.Drawing.Color.Transparent;
            this.btn_quay_lai.DisabledState.BorderColor = System.Drawing.Color.DarkGray;
            this.btn_quay_lai.DisabledState.CustomBorderColor = System.Drawing.Color.DarkGray;
            this.btn_quay_lai.DisabledState.FillColor = System.Drawing.Color.FromArgb(((int)(((byte)(169)))), ((int)(((byte)(169)))), ((int)(((byte)(169)))));
            this.btn_quay_lai.DisabledState.ForeColor = System.Drawing.Color.FromArgb(((int)(((byte)(141)))), ((int)(((byte)(141)))), ((int)(((byte)(141)))));
            this.btn_quay_lai.FillColor = System.Drawing.Color.Transparent;
            this.btn_quay_lai.Font = new System.Drawing.Font("Segoe UI", 9F);
            this.btn_quay_lai.ForeColor = System.Drawing.Color.White;
            this.btn_quay_lai.Image = ((System.Drawing.Image)(resources.GetObject("btn_quay_lai.Image")));
            this.btn_quay_lai.IndicateFocus = true;
            this.btn_quay_lai.Location = new System.Drawing.Point(-1, 2);
            this.btn_quay_lai.Margin = new System.Windows.Forms.Padding(4, 3, 4, 3);
            this.btn_quay_lai.Name = "btn_quay_lai";
            this.btn_quay_lai.ShadowDecoration.Mode = Guna.UI2.WinForms.Enums.ShadowMode.Circle;
            this.btn_quay_lai.Size = new System.Drawing.Size(60, 42);
            this.btn_quay_lai.TabIndex = 21;
            this.btn_quay_lai.Click += new System.EventHandler(this.btn_quay_lai_Click);
            // 
            // Add_Orders
            // 
            this.AcceptButton = this.themdonhang;
            this.AutoScaleDimensions = new System.Drawing.SizeF(8F, 16F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.BackColor = System.Drawing.Color.SeaGreen;
            this.ClientSize = new System.Drawing.Size(1162, 606);
            this.Controls.Add(this.btn_quay_lai);
            this.Controls.Add(this.panelOrder);
            this.Controls.Add(this.guna2Panel2);
            this.FormBorderStyle = System.Windows.Forms.FormBorderStyle.None;
            this.Margin = new System.Windows.Forms.Padding(3, 2, 3, 2);
            this.Name = "Add_Orders";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "Add_Orders";
            this.TopMost = true;
            this.WindowState = System.Windows.Forms.FormWindowState.Minimized;
            this.panelOrder.ResumeLayout(false);
            this.panelOrder.PerformLayout();
            this.guna2Panel2.ResumeLayout(false);
            this.guna2Panel2.PerformLayout();
            this.ResumeLayout(false);

        }

        #endregion
        private Guna.UI2.WinForms.Guna2Panel panelOrder;
        private Guna.UI2.WinForms.Guna2TextBox tenkhachhang;
        private Guna.UI2.WinForms.Guna2HtmlLabel guna2HtmlLabel3;
        private Guna.UI2.WinForms.Guna2HtmlLabel guna2HtmlLabel7;
        private Guna.UI2.WinForms.Guna2HtmlLabel label_quy;
        private Guna.UI2.WinForms.Guna2HtmlLabel guna2HtmlLabel2;
        private Guna.UI2.WinForms.Guna2HtmlLabel guna2HtmlLabel1;
        private Guna.UI2.WinForms.Guna2HtmlLabel guna2HtmlLabel9;
        private Guna.UI2.WinForms.Guna2Panel guna2Panel2;
        private Guna.UI2.WinForms.Guna2HtmlLabel guna2HtmlLabel8;
        private Guna.UI2.WinForms.Guna2Elipse guna2Elipse1;
        private Guna.UI2.WinForms.Guna2Button themdonhang;
        private System.Windows.Forms.DateTimePicker ngaydathang;
        private System.Windows.Forms.DateTimePicker traketqua;
        private Guna.UI2.WinForms.Guna2ComboBox quy;
        private System.Windows.Forms.Label lbl_error_ngaytra;
        private System.Windows.Forms.Label lbl_error_lack_of_inf;
        private System.Windows.Forms.Label lbl_error_khach_hang;
        private Guna.UI2.WinForms.Guna2CircleButton btn_quay_lai;
    }
}