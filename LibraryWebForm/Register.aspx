<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="LibraryWebForm.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h2>Qeydiyyat</h2>
    <input type="text" runat="server" id="txtUsername" placeholder="İstifadəçi adı" />
    <input type="text" runat="server" id="txtEmail" placeholder="E-mail" />
    <input type="password" runat="server" id="txtPasswd" placeholder="Şifrə" />
    
    <button id="btnSubmit" runat="server" onserverclick="btnSubmit_ServerClick" class="btn-modern">Qeydiyyatdan keç</button>
    
    <div class="link-text">
        Artıq hesabın var? <a href="Login.aspx">Giriş et</a>
    </div>
</asp:Content>
