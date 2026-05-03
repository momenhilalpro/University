<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Subjects.aspx.cs" Inherits="MyQuizPlatform.Subjects" %>
<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head>
    <title>اختر المادة</title>
    <style>
        body { font-family: sans-serif; background: #f0f2f5; text-align: center; padding: 50px; }
        .subject-container { display: flex; justify-content: center; gap: 20px; margin-top: 30px; }
        .card { 
            background: white; padding: 30px; border-radius: 15px; width: 150px; 
            box-shadow: 0 4px 8px rgba(0,0,0,0.1); cursor: pointer; transition: 0.3s;
            border-bottom: 5px solid #007bff;
        }
        .card:hover { transform: scale(1.1); background: #007bff; color: white; }
    </style>
</head>
<body>
    <h1>مرحباً بك.. اختر مادة الاختبار</h1>
    <div class="subject-container">
        <!-- عند الضغط سينتقل لصفحة الاختبار مع إرسال اسم المادة -->
        <div class="card" onclick="location.href='Quiz.aspx?sub=Crisis'"> <h3>ادارة الازمات </h3> </div>
        <div class="card" onclick="location.href='Quiz.aspx?sub=Strategy'"> <h3>الاداره الاستراتيجيه</h3> </div>
        <div class="card" onclick="location.href='Quiz.aspx?sub=البنيه التحتيه لتكنولوجيا المعلومات'"> <h3> البنيه التحتيه لتكنولوجيا المعلومات</h3> </div>
        <div class="card" onclick="location.href='Quiz.aspx?sub=تحليل وتصميم نظم المعلومات'"> <h3> تحليل وتصميم نظم المعلومات</h3> </div>
        <div class="card" onclick="location.href='Quiz.aspx?sub=ريادة الاعمال'"> <h3> ريادة الاعمال</h3> </div>
        <div class="card" onclick="location.href='Quiz.aspx?sub=المحاسبه الضريبيه'"> <h3> المحاسبه الضريبيه</h3> </div>

    </div>
</body>
</html>
