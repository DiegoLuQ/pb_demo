// app.js

document.addEventListener('DOMContentLoaded', () => {

    // Referencias a los elementos del DOM
    const form = document.getElementById('producto-form');
    const buscarIdInput = document.getElementById('buscarID');
    const btnBuscar = document.getElementById('btn-buscar');
    const btnGuardar = document.getElementById('btn-guardar');
    const mensajeDiv = document.getElementById('mensaje');

    // Inputs del formulario principal
    const inputs = {
        productoID: document.getElementById('productoID'),
        nombreProducto: document.getElementById('nombreProducto'),
        precio: document.getElementById('precio'),
        stock: document.getElementById('stock'),
        descripcion: document.getElementById('descripcion'),
        categoriaID: document.getElementById('categoriaID'),
        proveedorID: document.getElementById('proveedorID'),
        nombreCategoria: document.getElementById('nombreCategoria'),
        nombreProveedor: document.getElementById('nombreProveedor')
    };

    /**
     * Muestra un mensaje de alerta al usuario.
     * @param {string} texto - El mensaje a mostrar.
     * @param {string} tipo - 'success', 'danger', o 'info'.
     */
    const mostrarMensaje = (texto, tipo = 'info') => {
        mensajeDiv.innerHTML = `<div class="alert alert-${tipo}" role="alert">${texto}</div>`;
    };

    /**
     * Limpia el formulario y los mensajes.
     */
    const limpiarFormulario = () => {
        form.reset();
        inputs.nombreCategoria.textContent = '';
        inputs.nombreProveedor.textContent = '';
        btnGuardar.disabled = true;
        mensajeDiv.innerHTML = '';
    };

    /**
     * Rellena el formulario con los datos de un producto.
     * @param {object} producto - El objeto del producto devuelto por la API.
     */
    const rellenarFormulario = (producto) => {
        inputs.productoID.value = producto.ProductoID;
        inputs.nombreProducto.value = producto.NombreProducto;
        inputs.precio.value = producto.Precio;
        inputs.stock.value = producto.Stock;
        inputs.descripcion.value = producto.Descripcion;
        inputs.categoriaID.value = producto.CategoriaID; // Puede ser null
        inputs.proveedorID.value = producto.ProveedorID; // Puede ser null
        inputs.nombreCategoria.textContent = `Nombre: ${producto.NombreCategoria}`;
        inputs.nombreProveedor.textContent = `Nombre: ${producto.NombreProveedor}`;
        btnGuardar.disabled = false;
    };


    // --- MANEJADORES DE EVENTOS ---

    // Evento para el botón BUSCAR
    btnBuscar.addEventListener('click', async () => {
        const id = buscarIdInput.value.trim();
        if (!id) {
            mostrarMensaje('Por favor, ingrese un ID para buscar.', 'warning');
            return;
        }

        limpiarFormulario(); // Limpia el estado anterior

        try {
            const response = await fetch(`api_productos.php?id=${id}`);
            const data = await response.json();

            if (!response.ok) {
                throw new Error(data.error || `Error ${response.status}`);
            }

            mostrarMensaje('Producto cargado correctamente.', 'success');
            rellenarFormulario(data);

        } catch (error) {
            mostrarMensaje(`Error al buscar: ${error.message}`, 'danger');
        }
    });

    // Evento para el botón GUARDAR CAMBIOS
    form.addEventListener('submit', async (event) => {
        event.preventDefault(); // Prevenir el envío tradicional del formulario

        // Recolectar datos del formulario
        const productoData = {
            ProductoID: inputs.productoID.value,
            NombreProducto: inputs.nombreProducto.value,
            Precio: inputs.precio.value,
            Stock: inputs.stock.value,
            Descripcion: inputs.descripcion.value,
            CategoriaID: inputs.categoriaID.value,
            ProveedorID: inputs.proveedorID.value
        };

        // Validación simple en el frontend
        if (!productoData.ProductoID || !productoData.NombreProducto.trim()) {
            mostrarMensaje('El ID y el Nombre del Producto no pueden estar vacíos.', 'warning');
            return;
        }

        try {
            const response = await fetch('api_productos.php', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(productoData)
            });

            const result = await response.json();

            if (!response.ok) {
                throw new Error(result.error || `Error ${response.status}`);
            }

            if (result.success) {
                mostrarMensaje(result.success, 'success');
            } else {
                 mostrarMensaje(result.info, 'info');
            }

        } catch (error) {
            mostrarMensaje(`Error al guardar: ${error.message}`, 'danger');
        }
    });
});