Partial Public Class SiteMaster
    Inherits System.Web.UI.MasterPage

    Protected Sub Page_Load(sender As Object,
                            e As EventArgs) Handles Me.Load

        If Session("Username") Is Nothing Then

            Response.Redirect("~/Login.aspx", True)
            Return

        End If

        lblUser.Text =
            Session("FullName").ToString()

        lblGroup.Text =
            Session("Group").ToString()

        ' ROLE-BASED MENU

        Dim groupName As String =
            Session("Group").ToString()

        If groupName =
            "Maintenance-Admin" Then

            pnlAdmin.Visible = True

        Else

            pnlAdmin.Visible = False

        End If

    End Sub

    Protected Sub btnLogout_Click(sender As Object,
                                  e As EventArgs)

        Session.Clear()

        Session.Abandon()

        Response.Redirect("~/Login.aspx", True)

    End Sub

End Class