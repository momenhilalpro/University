using System;
using System.Data.OleDb;
using System.Web; // تأكد من وجود هذا الـ namespace

namespace MyQuizPlatform
{
    public partial class Login : System.Web.UI.Page
    {
        // يفضل استخدام المسار النسبي لضمان عمله في مجلد المشروع
        string connStr = @"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=|DataDirectory|\MyDatabase\QuizDB.accdb;";

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (OleDbConnection conn = new OleDbConnection(connStr))
            {
                string sql = "SELECT COUNT(*) FROM Users WHERE Username=@u AND [Password]=@p";
                OleDbCommand cmd = new OleDbCommand(sql, conn);
                cmd.Parameters.AddWithValue("@u", txtUsername.Text);
                cmd.Parameters.AddWithValue("@p", txtPassword.Text);

                try
                {
                    conn.Open();
                    int count = (int)cmd.ExecuteScalar();

                    if (count > 0)
                    {
                        // --- التعديل الجوهري هنا ---
                        // حفظ اسم المستخدم في الـ Session ليتم التعرف عليه في صفحة الحفظ
                        Session["UserName"] = txtUsername.Text;
                        // --------------------------

                        // تسجيل وقت الدخول
                        string updateSql = "UPDATE Users SET LastLogin=Now() WHERE Username=@u";
                        OleDbCommand upCmd = new OleDbCommand(updateSql, conn);
                        upCmd.Parameters.AddWithValue("@u", txtUsername.Text);
                        upCmd.ExecuteNonQuery();

                        lblMessage.ForeColor = System.Drawing.Color.Green;
                        lblMessage.Text = "تم تسجيل دخولك بنجاح!";

                        // الانتقال لصفحة المواد
                        Response.Redirect("Subjects.aspx");
                    }
                    else
                    {
                        lblMessage.Text = "اسم المستخدم أو كلمة المرور خطأ.";
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "خطأ في الاتصال: " + ex.Message;
                }
            }
        }
    }
}