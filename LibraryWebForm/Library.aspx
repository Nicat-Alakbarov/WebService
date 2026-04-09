<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Library.aspx.cs" Inherits="LibraryWebForm.Library" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
    body {
        display: block !important;
        height: auto !important;
        background-color: #f0f2f5 !important;
        padding: 0 !important;
        margin: 0 !important;
    }

    .container {
        all: unset !important;
        display: block !important;
    }

    .main-wrapper {
        display: flex;
        min-height: 100vh;
        width: 100%;
        background-color: #f0f2f5;
    }

    .side-panel {
        flex: 0 0 380px;
        background-color: #2c3e50;
        padding: 40px 30px 20px 30px;
        color: white;
        box-shadow: 10px 0 30px rgba(0,0,0,0.1);
        position: sticky;
        top: 0;
        height: 100vh;
        box-sizing: border-box;
        text-align: left;
        display: flex;
        flex-direction: column;
    }

    .side-panel h2 {
        font-size: 24px;
        font-weight: 600;
        margin-bottom: 30px;
        color: #ffffff;
        text-align: center;
        letter-spacing: 1px;
        border-bottom: 1px solid #34495e;
        padding-bottom: 20px;
    }

    .side-panel label {
        display: block;
        font-size: 13px;
        color: #bdc3c7;
        margin-bottom: 5px;
        margin-top: 15px;
    }

    .side-panel input[type="text"],
    .side-panel input[type="number"],
    .side-panel select {
        width: 100%;
        padding: 14px;
        border: 2px solid #34495e;
        border-radius: 10px;
        background-color: #34495e;
        color: white;
        box-sizing: border-box;
        font-size: 15px;
        transition: all 0.3s ease;
        outline: none;
        margin: 8px 0;
        display: block;
    }

    .side-panel select {
        appearance: none;
        -webkit-appearance: none;
        -moz-appearance: none;
        cursor: pointer;
        padding-right: 40px;
        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='24' height='24' viewBox='0 0 24 24' fill='none' stroke='%23bdc3c7' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
        background-repeat: no-repeat;
        background-position: right 15px center;
        background-size: 16px;
    }

    .side-panel input:focus,
    .side-panel select:focus {
        border-color: #3498db;
        background-color: #3d566e;
        box-shadow: 0 0 8px rgba(52, 152, 219, 0.3);
    }

    .side-panel select option {
        background-color: #2c3e50;
        color: white;
    }

    .btn-save {
        width: 100%;
        padding: 14px;
        background-color: #3498db;
        color: white;
        border: none;
        border-radius: 10px;
        cursor: pointer;
        font-size: 16px;
        font-weight: 600;
        margin-top: 25px;
        transition: all 0.3s ease;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    .btn-save:hover {
        background-color: #2980b9;
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
    }

    .panel-footer {
        margin-top: auto;
        text-align: center;
        border-top: 1px solid #34495e;
        padding-top: 20px;
        color: #7f8c8d;
    }

    .panel-footer i {
        font-size: 28px;
        margin-bottom: 10px;
        color: #34495e;
    }

    .panel-footer .sys-name {
        font-weight: 600;
        color: #bdc3c7;
        font-size: 14px;
        margin: 0;
        letter-spacing: 0.5px;
    }

    .panel-footer .sys-ver {
        font-size: 11px;
        margin: 5px 0 0 0;
    }

    .content-panel {
        flex: 1;
        padding: 40px;
        display: flex;
        flex-direction: column;
    }

    .top-nav {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 25px;
        padding: 0 10px;
    }

    .welcome-text {
        font-size: 16px;
        color: #34495e;
        font-weight: 500;
    }

    .welcome-text strong {
        color: #2c3e50;
        font-weight: bold;
    }

    .btn-logout {
        background-color: #fff;
        color: #e74c3c;
        border: 1px solid #f5b7b1;
        padding: 10px 18px;
        border-radius: 8px;
        cursor: pointer;
        font-weight: bold;
        font-size: 14px;
        display: flex;
        align-items: center;
        gap: 8px;
        transition: 0.3s ease;
        text-decoration: none;
    }

    .btn-logout:hover {
        background-color: #e74c3c;
        color: white;
        border-color: #e74c3c;
        transform: translateY(-2px);
        box-shadow: 0 4px 10px rgba(231, 76, 60, 0.2);
    }

    .table-container {
        background-color: white;
        padding: 30px;
        border-radius: 20px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.05);
        flex: 1;
    }

    .table-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
        border-bottom: 2px solid #f0f2f5;
        padding-bottom: 15px;
    }

    .table-header h1 {
        font-size: 26px;
        color: #2c3e50;
        margin: 0;
    }

    .modern-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0 8px;
    }

    .modern-table thead th {
        padding: 0px 20px;
        text-align: center;
        color: #7f8c8d;
        font-size: 13px;
        text-transform: uppercase;
        letter-spacing: 1px;
        border: none;
    }

    .modern-table tbody tr {
        background-color: #fff;
        box-shadow: 0 4px 12px rgba(0,0,0,0.04);
        transition: transform 0.2s;
    }

    .modern-table tbody tr:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.08);
    }

    .modern-table td {
        padding: 18px 15px;
        border: none;
        color: #2c3e50;
        font-size: 15px;
        vertical-align: middle;
        text-align: center;
    }

    .action-link {
        text-decoration: none;
        padding: 8px 12px;
        border-radius: 8px;
        font-size: 13px;
        margin-left: 5px;
        transition: 0.2s;
        display: inline-block;
        font-weight: 600;
    }

    .link-edit { background-color: #ebf5ff; color: #3498db; }
    .link-delete { background-color: #fff5f5; color: #e74c3c; }
    .action-link:hover { transform: scale(1.05); }

    input::-webkit-outer-spin-button,
    input::-webkit-inner-spin-button {
        -webkit-appearance: none;
        margin: 0;
    }
</style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="main-wrapper">
        <div class="side-panel">
            <div>
                <h2>İDARƏETMƏ PANELİ</h2>

                <label>Kitabın Adı</label>
                <input type="text" id="txtTitle" runat="server" placeholder="Məs, Əli və Nino" />

                <label>Müəllif</label>
                <input type="text" id="txtAuthor" runat="server" placeholder="Müəllifi daxil edin" />

                <label>Nəşr İli</label>
                <input type="number" id="txtYear" runat="server" placeholder="Məs: 1937" />

                <label>Janr</label>
                <select id="ddlGenre" runat="server">

                </select>

                <button runat="server" id="btn_save" onserverclick="btn_save_ServerClick" class="btn-save">
                    Yadda Saxla
                </button>
            </div>

            <div class="panel-footer">
                <i class="fa-solid fa-book-open-reader"></i>
                <p class="sys-name">Library Management System</p>
                <p class="sys-ver">Versiya 1.0.0 &copy; 2026</p>
            </div>
        </div>

        <div class="content-panel">
            <div class="top-nav">
                <div class="welcome-text">
                    Xoş gəlmisiniz, <strong id="userName" runat="server">Admin</strong>
                </div>
                <button runat="server" id="btn_logout" onserverclick="btn_logout_ServerClick" class="btn-logout">
                    <i class="fa-solid fa-right-from-bracket me-2"></i>Çıxış
                </button>
            </div>

            <div class="table-container">
                <div class="table-header">
                    <h1>Kitabxana</h1>
                    <div style="background: #f8f9fa; padding: 10px 20px; border-radius: 12px; border: 1px solid #e2e8f0; font-size: 14px;">
                        <span style="color: #7f8c8d;">Sistemdəki kitab sayı: </span>
                        <span id="bookCount" runat="server" style="font-weight: bold; color: #2c3e50;">0</span>
                    </div>
                </div>

                <table class="modern-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Kitabın Adı</th>
                            <th>Müəllif</th>
                            <th>İl</th>
                            <th>Janr</th>
                            <th>Əməliyyatlar</th>
                        </tr>
                    </thead>
                    <tbody id="library" runat="server"></tbody>
                </table>

                <div id="emptyMsg" runat="server" visible="false" style="text-align: center; padding: 60px; color: #94a3b8;">
                    <i class="fa-regular fa-folder-open" style="font-size: 48px; margin-bottom: 15px; display: block;"></i>
                    <span>Məlumat tapılmadı.</span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

