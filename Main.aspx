<%@ Page Language="VB"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="false"
    CodeBehind="Main.aspx.vb"
    Inherits="Maintenance_Report.Main" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <!-- PAGE CSS -->
    <link href="CSS/Main.css?v=2" rel="stylesheet" type="text/css" />

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard-card">

        <h1>
            Welcome to Maintenance Report System
        </h1>

        <p>
            Select a menu option from the sidebar to continue.
        </p>

    </div>

</asp:Content>