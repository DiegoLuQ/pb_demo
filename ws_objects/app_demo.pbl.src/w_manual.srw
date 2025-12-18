$PBExportHeader$w_manual.srw
forward
global type w_manual from window
end type
type sle_nom_prov from singlelineedit within w_manual
end type
type st_9 from statictext within w_manual
end type
type sle_nom_cat from singlelineedit within w_manual
end type
type st_8 from statictext within w_manual
end type
type cb_guardar from commandbutton within w_manual
end type
type cb_buscar from commandbutton within w_manual
end type
type sle_prov from singlelineedit within w_manual
end type
type sle_descripcion from singlelineedit within w_manual
end type
type sle_cat from singlelineedit within w_manual
end type
type sle_precio from singlelineedit within w_manual
end type
type sle_stock from singlelineedit within w_manual
end type
type sle_nombre from singlelineedit within w_manual
end type
type sle_id from singlelineedit within w_manual
end type
type st_7 from statictext within w_manual
end type
type st_6 from statictext within w_manual
end type
type st_5 from statictext within w_manual
end type
type st_4 from statictext within w_manual
end type
type st_3 from statictext within w_manual
end type
type st_2 from statictext within w_manual
end type
type st_1 from statictext within w_manual
end type
end forward

global type w_manual from window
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
sle_nom_prov sle_nom_prov
st_9 st_9
sle_nom_cat sle_nom_cat
st_8 st_8
cb_guardar cb_guardar
cb_buscar cb_buscar
sle_prov sle_prov
sle_descripcion sle_descripcion
sle_cat sle_cat
sle_precio sle_precio
sle_stock sle_stock
sle_nombre sle_nombre
sle_id sle_id
st_7 st_7
st_6 st_6
st_5 st_5
st_4 st_4
st_3 st_3
st_2 st_2
st_1 st_1
end type
global w_manual w_manual

on w_manual.create
this.sle_nom_prov=create sle_nom_prov
this.st_9=create st_9
this.sle_nom_cat=create sle_nom_cat
this.st_8=create st_8
this.cb_guardar=create cb_guardar
this.cb_buscar=create cb_buscar
this.sle_prov=create sle_prov
this.sle_descripcion=create sle_descripcion
this.sle_cat=create sle_cat
this.sle_precio=create sle_precio
this.sle_stock=create sle_stock
this.sle_nombre=create sle_nombre
this.sle_id=create sle_id
this.st_7=create st_7
this.st_6=create st_6
this.st_5=create st_5
this.st_4=create st_4
this.st_3=create st_3
this.st_2=create st_2
this.st_1=create st_1
this.Control[]={this.sle_nom_prov,&
this.st_9,&
this.sle_nom_cat,&
this.st_8,&
this.cb_guardar,&
this.cb_buscar,&
this.sle_prov,&
this.sle_descripcion,&
this.sle_cat,&
this.sle_precio,&
this.sle_stock,&
this.sle_nombre,&
this.sle_id,&
this.st_7,&
this.st_6,&
this.st_5,&
this.st_4,&
this.st_3,&
this.st_2,&
this.st_1}
end on

on w_manual.destroy
destroy(this.sle_nom_prov)
destroy(this.st_9)
destroy(this.sle_nom_cat)
destroy(this.st_8)
destroy(this.cb_guardar)
destroy(this.cb_buscar)
destroy(this.sle_prov)
destroy(this.sle_descripcion)
destroy(this.sle_cat)
destroy(this.sle_precio)
destroy(this.sle_stock)
destroy(this.sle_nombre)
destroy(this.sle_id)
destroy(this.st_7)
destroy(this.st_6)
destroy(this.st_5)
destroy(this.st_4)
destroy(this.st_3)
destroy(this.st_2)
destroy(this.st_1)
end on

event open;// Conexión ODBC
SQLCA.DBMS = "ODBC"
SQLCA.AutoCommit = False
SQLCA.DBParm = "ConnectString='DSN=db_prueba_32;UID=sa_diego;PWD=sa_diego'"

CONNECT USING SQLCA;

IF SQLCA.SQLCode <> 0 THEN
    MessageBox("Error", "No conectó: " + SQLCA.SQLErrText)
END IF
end event

type sle_nom_prov from singlelineedit within w_manual
integer x = 1833
integer y = 720
integer width = 855
integer height = 92
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
borderstyle borderstyle = stylelowered!
end type

type st_9 from statictext within w_manual
integer x = 1426
integer y = 728
integer width = 402
integer height = 64
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
string text = "Proveedor"
boolean focusrectangle = false
end type

type sle_nom_cat from singlelineedit within w_manual
integer x = 1801
integer y = 580
integer width = 855
integer height = 92
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
borderstyle borderstyle = stylelowered!
end type

type st_8 from statictext within w_manual
integer x = 1413
integer y = 604
integer width = 402
integer height = 64
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
string text = "Categoría"
boolean focusrectangle = false
end type

type cb_guardar from commandbutton within w_manual
integer x = 503
integer y = 872
integer width = 507
integer height = 112
integer taborder = 40
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
string text = "Guardar Cambios"
end type

event clicked;// 1. DECLARACIÓN DE VARIABLES
Long ll_id, ll_stock, ll_cat, ll_prov
String ls_nombre, ls_desc
Decimal ld_precio

// 2. RECOGER DATOS DE LOS CAMPOS DE TEXTO
ll_id = Long(sle_id.Text)
ls_nombre = sle_nombre.Text
// Convertimos texto a decimal, si está vacío asume 0
ld_precio = Dec(sle_precio.Text) 
ll_stock = Long(sle_stock.Text)
ls_desc = sle_descripcion.Text

// 3. VALIDACIÓN BÁSICA
IF ll_id = 0 THEN
    MessageBox("Error", "El ID del producto es obligatorio para saber cuál actualizar.")
    Return
END IF

IF ls_nombre = "" THEN
    MessageBox("Error", "El nombre del producto no puede estar vacío.")
    Return
END IF

// 4. MANEJO INTELIGENTE DE IDs (CATEGORÍA Y PROVEEDOR)
// Si la caja está vacía, queremos enviar NULL a la base de datos, no un 0.

// Para Categoría
IF sle_cat.Text = "" THEN
    SetNull(ll_cat) // Esta función hace que la variable sea NULL real
ELSE
    ll_cat = Long(sle_cat.Text)
END IF

// Para Proveedor
IF sle_prov.Text = "" THEN
    SetNull(ll_prov)
ELSE
    ll_prov = Long(sle_prov.Text)
END IF

// 5. EJECUTAR EL UPDATE (SQL)
// Nota: No guardamos sle_nom_cat ni sle_nom_prov, esos son solo visuales.

UPDATE Productos_PB
SET NombreProducto = :ls_nombre,
    Precio = :ld_precio,
    Stock = :ll_stock,
    Descripcion = :ls_desc,
    CategoriaID = :ll_cat,     // Aquí enviamos el número o NULL
    ProveedorID = :ll_prov     // Aquí enviamos el número o NULL
WHERE ProductoID = :ll_id
USING SQLCA;

// 6. VERIFICAR SI FUNCIONÓ
IF SQLCA.SQLCode = 0 THEN
    COMMIT USING SQLCA; // ¡Confirmar cambios!
    
    MessageBox("Éxito", "Producto actualizado correctamente.")
    
    // Opcional: Podrías llamar al evento del botón buscar para refrescar los nombres
    // cb_buscar.TriggerEvent(Clicked!) 
    
ELSE
    ROLLBACK USING SQLCA; // Deshacer cambios si hubo error
    
    // Verificamos si es un error de Clave Foránea (FK)
    // El error 547 en SQL Server suele ser violación de llave foránea
    IF Pos(SQLCA.SQLErrText, "FOREIGN KEY") > 0 THEN
        MessageBox("Error de Datos", "El ID de Categoría o Proveedor que ingresaste NO EXISTE en la base de datos.")
    ELSE
        MessageBox("Error al Guardar", "Error SQL: " + SQLCA.SQLErrText)
    END IF
END IF
end event

type cb_buscar from commandbutton within w_manual
integer x = 1435
integer y = 100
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

event clicked;// 1. Declarar variables (Asegúrate de tener ls_nom_cat y ls_nom_prov)
Long ll_id, ll_stock, ll_cat, ll_prov
String ls_nombre, ls_desc, ls_nom_cat, ls_nom_prov
Decimal ld_precio

// 2. Obtener el ID de la pantalla
ll_id = Long(sle_id.Text)

IF ll_id = 0 THEN
    MessageBox("Error", "Ingresa un ID válido")
    Return
END IF

// 3. EL SQL (Aquí es donde traemos el dato de la otra tabla)
// Fíjate que agregamos c.NombreCategoria y pr.NombreProveedor
SELECT p.NombreProducto, p.Precio, p.Stock, p.Descripcion, 
       p.CategoriaID, p.ProveedorID,
       c.NombreCategoria, pr.NombreProveedor
INTO :ls_nombre, :ld_precio, :ll_stock, :ls_desc, 
     :ll_cat, :ll_prov, 
     :ls_nom_cat, :ls_nom_prov    // <--- ESTO GUARDA EL DATO EN LA VARIABLE
FROM Productos_PB p
LEFT JOIN Categorias c ON p.CategoriaID = c.CategoriaID
LEFT JOIN Proveedores pr ON p.ProveedorID = pr.ProveedorID
WHERE p.ProductoID = :ll_id
USING SQLCA;

// 4. Verificar si hubo error
IF SQLCA.SQLCode = 100 THEN
    MessageBox("Aviso", "Producto no encontrado.")
    sle_nombre.Text = ""
    Return
ELSEIF SQLCA.SQLCode = -1 THEN
    MessageBox("Error SQL", SQLCA.SQLErrText)
    Return
END IF

// 5. ASIGNAR A LA PANTALLA (Aquí es donde se llena tu caja)
sle_nombre.Text = ls_nombre
sle_precio.Text = String(ld_precio)
sle_stock.Text  = String(ll_stock)

// Manejo de nulos (si descripción viene vacía)
IF IsNull(ls_desc) THEN sle_descripcion.Text = "" ELSE sle_descripcion.Text = ls_desc

// IDs (Los números)
IF IsNull(ll_cat) THEN sle_cat.Text = "" ELSE sle_cat.Text = String(ll_cat)
IF IsNull(ll_prov) THEN sle_prov.Text = "" ELSE sle_prov.Text = String(ll_prov)

// --- AQUI ESTA LA SOLUCION A TU PROBLEMA ---
// Llenamos la caja sle_nom_cat con la variable ls_nom_cat

IF IsNull(ls_nom_cat) THEN 
    sle_nom_cat.Text = "--- Sin Categoría ---" 
ELSE 
    sle_nom_cat.Text = ls_nom_cat 
END IF

// Lo mismo para el proveedor si lo agregas luego
IF IsNull(ls_nom_prov) THEN 
    sle_nom_prov.Text = "--- Sin Proveedor ---" 
ELSE 
    sle_nom_prov.Text = ls_nom_prov 
END IF
end event

type sle_prov from singlelineedit within w_manual
integer x = 517
integer y = 708
integer width = 855
integer height = 92
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
boolean enabled = false
borderstyle borderstyle = stylelowered!
end type

type sle_descripcion from singlelineedit within w_manual
integer x = 521
integer y = 496
integer width = 855
integer height = 92
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
borderstyle borderstyle = stylelowered!
end type

type sle_cat from singlelineedit within w_manual
integer x = 517
integer y = 592
integer width = 855
integer height = 92
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
boolean enabled = false
borderstyle borderstyle = stylelowered!
end type

type sle_precio from singlelineedit within w_manual
integer x = 526
integer y = 304
integer width = 855
integer height = 92
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
borderstyle borderstyle = stylelowered!
end type

type sle_stock from singlelineedit within w_manual
integer x = 521
integer y = 400
integer width = 855
integer height = 92
integer taborder = 30
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
borderstyle borderstyle = stylelowered!
end type

type sle_nombre from singlelineedit within w_manual
integer x = 521
integer y = 208
integer width = 855
integer height = 92
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
borderstyle borderstyle = stylelowered!
end type

type sle_id from singlelineedit within w_manual
integer x = 526
integer y = 112
integer width = 855
integer height = 92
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

type st_7 from statictext within w_manual
integer x = 101
integer y = 716
integer width = 402
integer height = 64
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
string text = "ID Proveedor"
boolean focusrectangle = false
end type

type st_6 from statictext within w_manual
integer x = 105
integer y = 608
integer width = 402
integer height = 64
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
string text = "ID Categoría"
boolean focusrectangle = false
end type

type st_5 from statictext within w_manual
integer x = 96
integer y = 508
integer width = 402
integer height = 64
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
string text = "Descripción"
boolean focusrectangle = false
end type

type st_4 from statictext within w_manual
integer x = 91
integer y = 416
integer width = 402
integer height = 64
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
string text = "Stock"
boolean focusrectangle = false
end type

type st_3 from statictext within w_manual
integer x = 91
integer y = 320
integer width = 402
integer height = 64
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
string text = "Precio"
boolean focusrectangle = false
end type

type st_2 from statictext within w_manual
integer x = 91
integer y = 224
integer width = 402
integer height = 64
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
string text = "Nombre"
boolean focusrectangle = false
end type

type st_1 from statictext within w_manual
integer x = 91
integer y = 120
integer width = 402
integer height = 64
integer textsize = -10
integer weight = 400
fontcharset fontcharset = ansi!
fontpitch fontpitch = variable!
fontfamily fontfamily = swiss!
string facename = "Tahoma"
long textcolor = 33554432
long backcolor = 67108864
string text = "ID Producto"
boolean focusrectangle = false
end type

