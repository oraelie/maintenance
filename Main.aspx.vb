Partial Public Class Main
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load

        If Session("Username") Is Nothing Then
            Response.Redirect("~/Login.aspx", True)
            Return
        End If

        Dim role As String = Session("Group").ToString()

        If role = "Maintenance_Admin" Then

            pnlAdminDashboard.Visible = True
            pnlUserView.Visible = False

        Else

            pnlAdminDashboard.Visible = False
            pnlUserView.Visible = True

        End If

    End Sub

End Class