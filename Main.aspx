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

    <!-- ================= USER VIEW (OLD PAGE) ================= -->
    <asp:Panel ID="pnlUserView" runat="server">

        <div style="padding:60px;text-align:center;">

            <h1>Maintenance System</h1>

            <p>You are logged in as a maintenance user.</p>

            <h3 style="color:#007f5c;">
                Limited Access Mode
            </h3>

        </div>

    </asp:Panel>

    <!-- ================= ADMIN DASHBOARD (YOUR FULL CODE) ================= -->
    <asp:Panel ID="pnlAdminDashboard" runat="server">

        <!-- PAGE HEADER -->

        <div class="page-header">

            <div>
                <h1>Dashboard</h1>

                <p>
                    Welcome to Maintenance Report Enterprise System
                </p>
            </div>

            <div class="header-actions">
                <button class="action-btn">
                    New Request
                </button>
            </div>

        </div>

        <!-- STATISTICS CARDS -->

        <div class="dashboard-grid">

            <div class="dashboard-card">
                <div class="card-icon blue">📌</div>
                <div class="card-info">
                    <h2>25</h2>
                    <p>Open Requests</p>
                </div>
            </div>

            <div class="dashboard-card">
                <div class="card-icon green">✔</div>
                <div class="card-info">
                    <h2>80</h2>
                    <p>Completed Tasks</p>
                </div>
            </div>

            <div class="dashboard-card">
                <div class="card-icon orange">⏳</div>
                <div class="card-info">
                    <h2>12</h2>
                    <p>Pending Approval</p>
                </div>
            </div>

            <div class="dashboard-card">
                <div class="card-icon red">⚠</div>
                <div class="card-info">
                    <h2>5</h2>
                    <p>Critical Issues</p>
                </div>
            </div>

        </div>

        <!-- SECOND ROW -->

        <div class="content-grid">

            <div class="dashboard-panel">

                <h2>Recent Maintenance Requests</h2>

                <table class="dashboard-table">
                    <tr>
                        <th>ID</th>
                        <th>Equipment</th>
                        <th>Status</th>
                        <th>Priority</th>
                    </tr>

                    <tr>
                        <td>#1001</td>
                        <td>Air Conditioner</td>
                        <td><span class="pending">Pending</span></td>
                        <td>Medium</td>
                    </tr>

                    <tr>
                        <td>#1002</td>
                        <td>Generator</td>
                        <td><span class="progress">In Progress</span></td>
                        <td>High</td>
                    </tr>

                    <tr>
                        <td>#1003</td>
                        <td>Water Pump</td>
                        <td><span class="completed">Completed</span></td>
                        <td>Low</td>
                    </tr>

                </table>

            </div>

            <div class="dashboard-panel">

                <h2>Quick Actions</h2>

                <button class="quick-btn">Create Request</button>
                <button class="quick-btn">Generate Report</button>
                <button class="quick-btn">Settings</button>

            </div>

        </div>

    </asp:Panel>

</asp:Content>