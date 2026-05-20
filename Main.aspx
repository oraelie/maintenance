<%@ Page Language="VB"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="false"
    CodeBehind="Main.aspx.vb"
    Inherits="Maintenance_Report.Main" %>

<asp:Content ID="HeadContent"
    ContentPlaceHolderID="head"
    runat="server">

    <link href="CSS/Main.css"
        rel="stylesheet"
        type="text/css" />

</asp:Content>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="page-header">

        <h1>
            Welcome to Maintenance Report System
        </h1>

        <p>
            Monitor maintenance operations and system activities.
        </p>

    </div>

    <div class="dashboard-grid">

        <!-- CARD 1 -->

        <div class="dashboard-card">

            <div class="card-icon blue">

                <i class="fa-solid fa-screwdriver-wrench"></i>

            </div>

            <div class="card-info">

                <h2>25</h2>

                <p>Open Requests</p>

            </div>

        </div>

        <!-- CARD 2 -->

        <div class="dashboard-card">

            <div class="card-icon green">

                <i class="fa-solid fa-check"></i>

            </div>

            <div class="card-info">

                <h2>80</h2>

                <p>Completed Tasks</p>

            </div>

        </div>

        <!-- CARD 3 -->

        <div class="dashboard-card">

            <div class="card-icon orange">

                <i class="fa-solid fa-clock"></i>

            </div>

            <div class="card-info">

                <h2>12</h2>

                <p>Pending Requests</p>

            </div>

        </div>

        <!-- CARD 4 -->

        <div class="dashboard-card">

            <div class="card-icon red">

                <i class="fa-solid fa-triangle-exclamation"></i>

            </div>

            <div class="card-info">

                <h2>5</h2>

                <p>Critical Issues</p>

            </div>

        </div>

         <!-- CARD 5 -->

 <div class="dashboard-card">

     <div class="card-icon red">

         <i class="fa-etch fa-solid fa-comments"></i>

     </div>

     <div class="card-info">

         <h2>0</h2>

         <p>Comments</p>

     </div>

 </div>
    </div>

    <div class="dashboard-panel">

        <h2>
            System Overview
        </h2>

        <p>
            Welcome to the enterprise maintenance management dashboard.
            Use the sidebar to access reports operations.
        </p>

    </div>

</asp:Content>