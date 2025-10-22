Public Class cadastroUsuário
    Private Sub cadastroUsuário_Load(sender As Object, e As EventArgs) Handles MyBase.Load
        Conectar_banco_mysql()
        Carregar_dadosUsuarios()
    End Sub

    Private Sub btn_gravar_Click(sender As Object, e As EventArgs) Handles btn_gravar.Click
        Try
            sql = $"select * from tb_usuarios where usuario='{txt_userUsuario.Text}'"
            rs = db.Execute(sql)
            If rs.EOF = False Then 'se existir o cpf na tabela
                sql = $"update tb_usuarios set email='{txt_emailUsuario}
                                               usuario='{txt_userUsuario.Text}',
                                               senha='{txt_senhaUsuario.Text}'"
                rs = db.Execute(UCase(sql))
                MsgBox("Dados alterados com sucesso!", MsgBoxStyle.Exclamation + MsgBoxStyle.OkOnly, "atenção")
            Else
                status = 0
                sql = $"insert into tb_usuarios ( email, usuario, senha, status) values 
                      ('{txt_emailUsuario.Text}', '{txt_userUsuario.Text}', '{txt_senhaUsuario.Text}', {status})"  'citando pois id é autoincremento
                rs = db.Execute(UCase(sql))
                MsgBox("Dados gravados com sucesso!", MsgBoxStyle.Information + MsgBoxStyle.OkOnly, "aviso")
            End If
            Carregar_dadosUsuarios()
            txt_emailUsuario.Clear()
            txt_userUsuario.Clear()
            txt_senhaUsuario.Clear()
            txt_confirmarSenha.Clear()
            txt_emailUsuario.Focus()

        Catch ex As Exception
            MsgBox("Erro ao gravar!", MsgBoxStyle.Critical + MsgBoxStyle.OkOnly, "aviso")
            txt_emailUsuario.Clear()
            txt_userUsuario.Clear()
            txt_senhaUsuario.Clear()
            txt_confirmarSenha.Clear()
        End Try
    End Sub


    'quando perde o foco verifica se as senhas coincidem'
    Private Sub txt_confirmarSenha_LostFocus(sender As Object, e As EventArgs) Handles txt_confirmarSenha.LostFocus
        If txt_confirmarSenha.Text <> txt_senhaUsuario.Text Then
            MsgBox("As senhas não coincidem!", MsgBoxStyle.Exclamation + MsgBoxStyle.OkOnly, "AVISO")
        End If
    End Sub

    Private Sub dgv_usuarios_CellContentClick(sender As Object, e As DataGridViewCellEventArgs) Handles dgv_usuarios.CellContentClick
        Try
            With dgv_usuarios
                If .CurrentRow.Cells(4).Selected = True Then
                    aux_usuario = .CurrentRow.Cells(2).Value
                    status = 1
                    sql = $"update tb_usuarios set status = {status} where usuario = '{aux_usuario}'"
                    rs = db.Execute(sql)
                    MsgBox("Usuário adicionado!", MsgBoxStyle.Exclamation)
                ElseIf .CurrentRow.Cells(5).Selected = True Then
                    resp = MsgBox("Deseja realmente bloquear?", MsgBoxStyle.Question + MsgBoxStyle.YesNo, "atenção")
                    If resp = MsgBoxResult.Yes Then
                        aux_usuario = .CurrentRow.Cells(2).Value
                        status = 0
                        sql = $"update tb_usuarios set status = {status} where usuario = '{aux_usuario}'"
                        rs = db.Execute(sql)
                        MsgBox("Usuário bloqueado!", MsgBoxStyle.Exclamation)
                    End If
                Else
                    Exit Sub ''faça nada se for 0, 1 e 2
                End If
            End With
        Catch ex As Exception
            MsgBox("Erro de processamento!", MsgBoxStyle.Critical + MsgBoxStyle.OkOnly, "Atenção!")
        End Try

    End Sub
End Class