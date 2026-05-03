using System;
using System.Data.OleDb;

namespace MyQuizPlatform
{
    public partial class SaveScore : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                // 1. التأكد من استقبال البيانات (لو فيه حاجة فاضية هنحط قيمة افتراضية عشان ميعملش خطأ)
                string TotalScore = Request.QueryString["TotalScore"] ?? "0";
                string subject = Request.QueryString["sub"] ?? "عام";
                string grade = Request.QueryString["grade"] ?? "غير محدد";
                string studentName = Session["UserName"] != null ? Session["UserName"].ToString() : "طالب جديد";

                string dbPath = @"C:\Users\TH\Desktop\University_Database_System\MyQuizPlatform\MyQuizPlatform\App_Data\MyDatabase\QuizDB.accdb";
                // إضافة Mode=Share Deny None لضمان عدم القفل
                string connStr = "Provider=Microsoft.ACE.OLEDB.12.0;Data Source=" + dbPath + ";Mode=Share Deny None;";

                using (OleDbConnection conn = new OleDbConnection(connStr))
                {
                    // استخدمنا أسماء الحقول اللي عندك بالظبط: UserName, SubjectName, TotlaScore, Grade
                    string query = "INSERT INTO ExamResults (UserName, SubjectName, TotalScore, Grade) VALUES (@name, @sub, @score, @grade)";

                    using (OleDbCommand cmd = new OleDbCommand(query, conn))
                    {
                        // ربط كل اسم بالقيمة بتاعته (ده أضمن بكتير من علامات الاستفهام)
                        cmd.Parameters.AddWithValue("@name", studentName);
                        cmd.Parameters.AddWithValue("@sub", subject);
                        cmd.Parameters.AddWithValue("@score", TotalScore);
                        cmd.Parameters.AddWithValue("@grade", grade);

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }
                // استبدل Subjects.aspx بالاسم الحقيقي لصفحة المواد في مشروعك
                Response.Write("<script>alert('تم حفظ النتيجة بنجاح!'); window.location.href='Subjects.aspx';</script>");
            }
            catch (Exception ex)
            {
                // لو لسه فيه غلط، الرسالة دي هتقول لنا بالظبط فين
                Response.Write("حدث خطأ في البيانات: " + ex.Message);
            }
        }
          }
                }
            
        
    
