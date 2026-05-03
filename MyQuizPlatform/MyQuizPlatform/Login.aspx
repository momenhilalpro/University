<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MyQuizPlatform.Login" %>
<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <title>منصة اختبارات </title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f7f6; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .login-container { background: white; padding: 40px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); width: 350px; text-align: center; border-top: 5px solid #007bff; }
        h2 { color: #333; margin-bottom: 20px; }
        .input-field { width: 100%; padding: 12px; margin: 10px 0; border: 1px solid #ddd; border-radius: 8px; box-sizing: border-box; }
        .btn-login { width: 100%; padding: 12px; background-color: #007bff; border: none; color: white; border-radius: 8px; cursor: pointer; font-size: 16px; font-weight: bold; }
        .btn-login:hover { background-color: #0056b3; }
        .error-msg { color: red; font-size: 14px; margin-top: 10px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h2>دخول المنصة</h2>
            <h3>يرجي حفظ كلمة المرور</h3>
            <h3>يوجد بالمنصه اختبارات للفرقة الثالثه : شعبة نظم  </h3>
            <h3>م. مؤمن هلال محمود يس</h3>

            <asp:TextBox ID="txtUsername" runat="server" CssClass="input-field" placeholder="اسم الطالب"></asp:TextBox>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="input-field" TextMode="Password" placeholder="كلمة المرور"></asp:TextBox>
            <asp:Button ID="btnLogin" runat="server" Text="دخول" CssClass="btn-login" OnClick="btnLogin_Click" />
            <asp:Label ID="lblMessage" runat="server" CssClass="error-msg"></asp:Label>
        </div>
    </form>
</body>
</html>
