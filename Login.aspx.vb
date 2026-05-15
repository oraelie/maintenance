Imports System.DirectoryServices.AccountManagement

Partial Public Class Login
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object,
                            e As EventArgs) Handles Me.Load

        ' PREVENT CACHE

        Response.Cache.SetCacheability(HttpCacheability.NoCache)

        Response.Cache.SetNoStore()

        Response.Cache.SetExpires(DateTime.UtcNow.AddMinutes(-1))

        Response.Cache.SetRevalidation(HttpCacheRevalidation.AllCaches)

        Response.AppendHeader(
            "Cache-Control",
            "no-store, no-cache, must-revalidate, max-age=0")

        Response.AppendHeader(
            "Pragma",
            "no-cache")

        If Not IsPostBack Then

            txtUsername.Text = ""
            txtPassword.Text = ""

        End If

    End Sub

    Protected Sub Page_PreRender(sender As Object,
                                 e As EventArgs) Handles Me.PreRender

        txtUsername.Attributes("value") = ""

        txtPassword.Attributes("value") = ""

    End Sub

    Protected Sub btnLogin_Click(sender As Object,
                                 e As EventArgs)

        Dim domain As String = "uls.edu.lb"

        Dim username As String =
            txtUsername.Text.Trim()

        Dim password As String =
            txtPassword.Text.Trim()

        Try

            Using pc As New PrincipalContext(
                ContextType.Domain,
                domain)

                If Not pc.ValidateCredentials(
                    username,
                    password) Then

                    lblMessage.Text =
                        "Invalid username or password."

                    Exit Sub

                End If

                Dim user As UserPrincipal =
                    UserPrincipal.FindByIdentity(
                        pc,
                        username)

                If user Is Nothing Then

                    lblMessage.Text =
                        "User not found in AD."

                    Exit Sub

                End If

                Dim groupName As String = ""

                If user.IsMemberOf(
                    pc,
                    IdentityType.Name,
                    "Maintenance_Admin") Then

                    groupName = "Maintenance_Admin"

                ElseIf user.IsMemberOf(
                    pc,
                    IdentityType.Name,
                    "Maintenance_Users") Then

                    groupName =
                        "Maintenance_Users"

                Else

                    lblMessage.Text =
                        "Access denied."

                    Exit Sub

                End If

                Dim fullName As String =
                    user.GivenName & " " & user.Surname

                Session("Username") = username
                Session("FullName") = fullName
                Session("Group") = groupName

                Response.Redirect("~/Main.aspx", True)

            End Using

        Catch ex As Exception

            lblMessage.Text =
                "Error: " & ex.Message

        End Try

    End Sub

End Class