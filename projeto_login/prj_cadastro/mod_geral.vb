Imports System.Data.Odbc
Imports System.Diagnostics.Eventing.Reader
Imports System.Runtime.Remoting.Channels
Imports System.Security.Cryptography

Module mod_geral
    Public db As New ADODB.Connection
    Public rs As New ADODB.Recordset
    Public diretorio, sql, aux_cpf, aux_usuario, resp As String
    Public cont As Integer
    Public dir_banco = Application.StartupPath & "\banco\cadastro.mdb"
    Public status As Integer

    Sub Conectar_banco_mysql()
        Try
            db = CreateObject("ADODB.Connection")
            db.Open("DRIVER={MySQL ODBC 3.51 Driver};SERVER=localhost;DATABASE=cad_clientes_adsma2;UID=root;PWD=usbw;port=3307;option=3;")
            MsgBox("Conexão ok!", MsgBoxStyle.Information + MsgBoxStyle.OkOnly, "AVISO")
        Catch ex As Exception
            MsgBox("Erro ao conectar!", MsgBoxStyle.Critical + MsgBoxStyle.OkOnly, "AVISO")
        End Try
    End Sub

    Sub Carregar_dados()
        With frm_cadastro.dgv_dados
            sql = "select * from tb_cliente order by nome asc"
            rs = db.Execute(sql)
            cont = 1
            .Rows.Clear()
            Do While rs.EOF = False
                .Rows.Add(cont, rs.Fields(1).Value, rs.Fields(2).Value, Nothing, Nothing)
                rs.MoveNext()
                cont = cont + 1
            Loop
        End With
    End Sub

    Sub Carregar_tipo_dados()
        With frm_cadastro.cmb_campo.Items
            .Add("CPF")
            .Add("NOME")
        End With
        frm_cadastro.cmb_campo.SelectedIndex = 1
    End Sub

    Sub Carregar_dadosUsuarios()
        With cadastroUsuário.dgv_usuarios
            sql = $"select * from tb_usuarios"
            rs = db.Execute(sql)
            .Rows.Clear()
            cont = 1
            Do While rs.EOF = False
                .Rows.Add(cont, rs.Fields(1).Value, rs.Fields(2).Value, rs.Fields(3).Value, Nothing)
                rs.MoveNext()
                cont = cont + 1
            Loop
        End With
    End Sub
End Module