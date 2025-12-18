$PBExportHeader$w_main.srw
forward
global type w_main from window
end type
type cb_1 from commandbutton within w_main
end type
type dw_1 from datawindow within w_main
end type
end forward

global type w_main from window
integer width = 3803
integer height = 1584
boolean titlebar = true
string title = "Untitled"
boolean controlmenu = true
boolean minbox = true
boolean maxbox = true
boolean resizable = true
long backcolor = 67108864
string icon = "AppIcon!"
boolean center = true
cb_1 cb_1
dw_1 dw_1
end type
global w_main w_main

on w_main.create
this.cb_1=create cb_1
this.dw_1=create dw_1
this.Control[]={this.cb_1,&
this.dw_1}
end on

on w_main.destroy
destroy(this.cb_1)
destroy(this.dw_1)
end on

event open;// 1. Configuración de conexión (Esto ya lo tenías)
SQLCA.DBMS = "ODBC"
SQLCA.AutoCommit = False
SQLCA.DBParm = "ConnectString='DSN=db_prueba_32;UID=sa_diego;PWD=sa_diego'"

// 2. Conectar
CONNECT USING SQLCA;

// 3. Verificar error
IF SQLCA.SQLCode <> 0 THEN
    MessageBox("Error", "No conectó: " + SQLCA.SQLErrText)
    Return // Si falla, que se detenga aquí
END IF

// --- AQUÍ ESTÁ EL CAMBIO ---
// Una vez conectado, cargamos los datos automáticamente:

dw_1.SetTransObject(SQLCA) // Asignamos la transacción
dw_1.Retrieve()            // Traemos los datos
end event

type cb_1 from commandbutton within w_main
integer x = 233
integer y = 80
integer width = 402
integer height = 112
integer taborder = 10
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "none"
end type

event clicked;// Le decimos al DataWindow que use la conexión que abrimos antes
dw_1.SetTransObject(SQLCA)

// Le ordenamos que traiga los datos
dw_1.Retrieve()
end event

type dw_1 from datawindow within w_main
integer x = 233
integer y = 320
integer width = 2546
integer height = 952
integer taborder = 10
string title = "none"
string dataobject = "d_datosv2"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

