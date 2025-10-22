Public Class login
    Private Sub btn_entrar_Click(sender As Object, e As EventArgs) Handles btn_entrar.Click
        Try
            If txt_usuario.Text = "admin" And txt_senha.Text = "admin" Then
                cadastroUsuário.Show()
                'Me.Close()
            Else
                Conectar_banco_mysql()
                Carregar_dadosUsuarios()
                sql = $"select * from tb_usuarios where usuario = '{txt_usuario.Text}'"
                rs = db.Execute(sql)
                If status = 0 Then
                    MsgBox("Usuário bloqueado!, contate o admin", MsgBoxStyle.Information + MsgBoxStyle.OkOnly, "atenção")
                    txt_usuario.Clear()
                    txt_senha.Clear()
                Else
                    frm_cadastro.Show()
                End If
            End If
        Catch ex As Exception
            MsgBox("Usuário não tem acesso!, contate o admin", MsgBoxStyle.Information + MsgBoxStyle.OkOnly)
        End Try
    End Sub
End Class