<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="LibraryWebForm.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2>Giriş</h2>
    <input id="txtUsername" runat="server" type="text" placeholder="İstifadəçi adı" />
    <input id="txtPasswd" runat="server" type="password" placeholder="Şifrə" />

    <button id="btnLogin" runat="server" onserverclick="btnLogin_ServerClick" class="btn-modern">Daxil ol</button>

    <div class="link-text">
        Hesabın yoxdur? <a href="Register.aspx">Qeydiyyatdan keç</a>
    </div>
</asp:Content>
