Partial Public Class Main
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object,
                            e As EventArgs) Handles Me.Load

        ' SESSION CHECK
        If Session("Username") Is Nothing Then

            Response.Redirect("~/Login.aspx", True)
            Return

        End If

    End Sub

End Class