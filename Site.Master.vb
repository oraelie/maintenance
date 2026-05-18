Partial Public Class SiteMaster
    Inherits System.Web.UI.MasterPage

    Protected Sub Page_Load(sender As Object,
                            e As EventArgs) Handles Me.Load

        ' SESSION CHECK
        If Session("Username") Is Nothing Then

            Response.Cache.SetCacheability(HttpCacheability.NoCache)
            Response.Cache.SetNoStore()
            Response.Cache.SetExpires(DateTime.UtcNow.AddSeconds(-1))
            Response.Cache.SetRevalidation(HttpCacheRevalidation.AllCaches)

            Response.AppendHeader("Pragma", "no-cache")
            Response.AppendHeader("Cache-Control",
                                  "no-store, no-cache, must-revalidate")

            Response.Redirect("~/Login.aspx", True)
            Return

        End If

        ' CACHE BLOCK
        Response.Cache.SetCacheability(HttpCacheability.NoCache)
        Response.Cache.SetNoStore()
        Response.Cache.SetExpires(DateTime.UtcNow.AddSeconds(-1))
        Response.Cache.SetRevalidation(HttpCacheRevalidation.AllCaches)

        Response.AppendHeader("Pragma", "no-cache")
        Response.AppendHeader("Cache-Control",
                              "no-store, no-cache, must-revalidate")

        ' USER INFO
        lblUser.Text = Session("FullName").ToString()

        lblGroup.Text = Session("Group").ToString()

        ' ADMIN MENU
        If Session("Group").ToString() = "Maintenance_Admin" Then

            pnlAdmin.Visible = True

        Else

            pnlAdmin.Visible = False

        End If

    End Sub

    Protected Sub btnLogout_Click(sender As Object,
                                  e As EventArgs)

        ' CLEAR SESSION
        Session.Clear()
        Session.Abandon()

        ' CLEAR CACHE
        Response.Cache.SetCacheability(HttpCacheability.NoCache)
        Response.Cache.SetNoStore()
        Response.Cache.SetExpires(DateTime.UtcNow.AddSeconds(-1))
        Response.Cache.SetRevalidation(HttpCacheRevalidation.AllCaches)

        Response.AppendHeader("Pragma", "no-cache")
        Response.AppendHeader("Cache-Control",
                              "no-store, no-cache, must-revalidate")

        ' EXPIRE AUTH COOKIE
        If Request.Cookies("ASP.NET_SessionId") IsNot Nothing Then

            Dim cookie As New HttpCookie("ASP.NET_SessionId")
            cookie.Expires = DateTime.Now.AddDays(-1)

            Response.Cookies.Add(cookie)

        End If

        Response.Redirect("~/Login.aspx", True)

    End Sub

End Class