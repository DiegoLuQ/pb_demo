$PBExportHeader$w_mantenimiento.srw
forward
global type w_mantenimiento from window
end type
type cb_guardar from commandbutton within w_mantenimiento
end type
type dw_detalle from datawindow within w_mantenimiento
end type
type cb_buscar from commandbutton within w_mantenimiento
end type
type sle_buscar from singlelineedit within w_mantenimiento
end type
end forward

global type w_mantenimiento from window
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
cb_guardar cb_guardar
dw_detalle dw_detalle
cb_buscar cb_buscar
sle_buscar sle_buscar
end type
global w_mantenimiento w_mantenimiento

on w_mantenimiento.create
this.cb_guardar=create cb_guardar
this.dw_detalle=create dw_detalle
this.cb_buscar=create cb_buscar
this.sle_buscar=create sle_buscar
this.Control[]={this.cb_guardar,&
this.dw_detalle,&
this.cb_buscar,&
this.sle_buscar}
end on

on w_mantenimiento.destroy
destroy(this.cb_guardar)
destroy(this.dw_detalle)
destroy(this.cb_buscar)
destroy(this.sle_buscar)
end on

event open;// Conexión (Asegúrate de copiar tu código de conexión ODBC aquí o usar una función global si ya sabes)
SQLCA.DBMS = "ODBC"
SQLCA.AutoCommit = False
SQLCA.DBParm = "ConnectString='DSN=db_prueba_32;UID=sa_diego;PWD=sa_diego'"

CONNECT USING SQLCA;

dw_detalle.SetTransObject(SQLCA)
dw_detalle.Retrieve() // Trae todos los productos a memoria
end event

type cb_guardar from commandbutton within w_mantenimiento
integer x = 686
integer y = 1276
integer width = 507
integer height = 112
integer taborder = 30
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "Guardar Cambios"
end type

event clicked;IF dw_detalle.Update() = 1 THEN
    COMMIT USING SQLCA; // Confirma los cambios en SQL Server
    MessageBox("Éxito", "Datos guardados correctamente.")
ELSE
    ROLLBACK USING SQLCA; // Deshace si hubo error
    MessageBox("Error", "No se pudo guardar: " + SQLCA.SQLErrText)
END IF
end event

type dw_detalle from datawindow within w_mantenimiento
integer x = 224
integer y = 404
integer width = 2706
integer height = 816
integer taborder = 20
string title = "none"
string dataobject = "d_detalle_producto"
boolean livescroll = true
borderstyle borderstyle = stylelowered!
end type

type cb_buscar from commandbutton within w_mantenimiento
integer x = 841
integer y = 76
integer width = 402
integer height = 112
integer taborder = 20
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "Buscar"
end type

event clicked;String ls_texto, ls_filtro

// Obtenemos lo que escribiste en la caja
ls_texto = sle_buscar.Text

IF IsNull(ls_texto) OR ls_texto = "" THEN
    // Si está vacío, quitamos el filtro para ver todo
    dw_detalle.SetFilter("")
    dw_detalle.Filter()
    Return
END IF

// Verificamos si escribiste un número (Búsqueda por ID) o texto (Nombre)
IF IsNumber(ls_texto) THEN
    // Filtro por ID exacto
    ls_filtro = "productoid = " + ls_texto
ELSE
    // Filtro por Nombre (El 'like' y los '%' permiten buscar coincidencias parciales)
    // Convertimos a mayúsculas (Upper) para que no importe si escribes minúsculas
    ls_filtro = "upper(nombreproducto) like '%" + Upper(ls_texto) + "%'"
END IF

// Aplicamos el filtro
dw_detalle.SetFilter(ls_filtro)
dw_detalle.Filter()

// Si no encontró nada, avisar
IF dw_detalle.RowCount() = 0 THEN
    MessageBox("Aviso", "No se encontraron productos.")
    // Limpiamos filtro para mostrar todo de nuevo
    dw_detalle.SetFilter("")
    dw_detalle.Filter()
END IF
end event

type sle_buscar from singlelineedit within w_mantenimiento
integer x = 302
integer y = 84
integer width = 402
integer height = 112
integer taborder = 10
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
borderstyle borderstyle = stylelowered!
end type

