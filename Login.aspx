<%@ Page Language="VB"
    AutoEventWireup="false"
    CodeBehind="Login.aspx.vb"
    Inherits="Maintenance_Report.Login" %>

<!DOCTYPE html>

<html>
<head runat="server">

    <title>Maintenance Report Login</title>

    <link href="CSS/Login.css"
          rel="stylesheet" />

    <!-- BACK BUTTON + AUTOFILL PROTECTION -->
    <script>

		function clearLoginForm() {

			document.getElementById('<%= txtUsername.ClientID %>').value = "";
            document.getElementById('<%= txtPassword.ClientID %>').value = "";

		}

		window.onload = function () {

			clearLoginForm();

		};

		window.onpageshow = function (event) {

			if (event.persisted) {

				clearLoginForm();

				window.location.reload();

			}

		};

	</script>
    
    <script>

		window.history.forward();

		function noBack() {
			window.history.forward();
		}

	</script>

</head>

<body onload="noBack();"onpageshow="if (event.persisted) noBack();">

<form id="form1"
      runat="server"
      autocomplete="off">

    <!-- fake fields to trick browser autofill -->

    <input type="text" style="display:none" />

    <input type="password" style="display:none" />

    <div class="login-box">

        <h2>
            Maintenance Report
        </h2>

        Username

        <asp:TextBox
            ID="txtUsername"
            runat="server"
            CssClass="input-box"
            autocomplete="off"
            AutoCompleteType="Disabled"
            spellcheck="false">
        </asp:TextBox>

        <br /><br />

        Password

        <asp:TextBox
            ID="txtPassword"
            runat="server"
            TextMode="Password"
            CssClass="input-box"
            autocomplete="new-password"
            AutoCompleteType="Disabled">
        </asp:TextBox>

        <br /><br />

        <asp:Button
            ID="btnLogin"
            runat="server"
            Text="Login"
            CssClass="login-btn"
            OnClick="btnLogin_Click" />

        <br /><br />

        <asp:Label
            ID="lblMessage"
            runat="server"
            CssClass="error-label">
        </asp:Label>

    </div>

</form>

</body>
</html>