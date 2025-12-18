<?php
// api_productos.php

header('Content-Type: application/json'); // La respuesta siempre será JSON
require_once 'db.php';

// Obtenemos la conexión a la base de datos
try {
    $db = Database::getInstance();
    $pdo = $db->getConnection();
} catch (Exception $e) {
    // Si la conexión falla desde db.php, se termina la ejecución allí.
    // Este catch es una salvaguarda adicional.
    http_response_code(500);
    echo json_encode(['error' => 'No se pudo establecer la conexión con la base de datos.']);
    exit;
}

$method = $_SERVER['REQUEST_METHOD'];

switch ($method) {
    case 'GET':
        handleGet($pdo);
        break;
    case 'POST':
        handlePost($pdo);
        break;
    default:
        http_response_code(405); // Method Not Allowed
        echo json_encode(['error' => 'Método no permitido']);
        break;
}

/**
 * Maneja la lógica de búsqueda de productos (Lectura).
 * @param PDO $pdo El objeto de conexión a la base de datos.
 */
function handleGet($pdo) {
    if (!isset($_GET['id']) || !is_numeric($_GET['id'])) {
        http_response_code(400); // Bad Request
        echo json_encode(['error' => 'Se requiere un ProductoID numérico.']);
        return;
    }

    $productoID = intval($_GET['id']);

    // Consulta con LEFT JOIN y COALESCE para manejar los nulos como se requiere
    $sql = "SELECT
                p.ProductoID,
                p.NombreProducto,
                p.Precio,
                p.Stock,
                p.Descripcion,
                p.CategoriaID,
                p.ProveedorID,
                COALESCE(c.NombreCategoria, '--- Sin Categoría ---') AS NombreCategoria,
                COALESCE(pr.NombreProveedor, '--- Sin Proveedor ---') AS NombreProveedor
            FROM
                Productos_PB p
            LEFT JOIN
                Categorias c ON p.CategoriaID = c.CategoriaID
            LEFT JOIN
                Proveedores pr ON p.ProveedorID = pr.ProveedorID
            WHERE
                p.ProductoID = :id";

    try {
        $stmt = $pdo->prepare($sql);
        $stmt->bindParam(':id', $productoID, PDO::PARAM_INT);
        $stmt->execute();

        $producto = $stmt->fetch(PDO::FETCH_ASSOC);

        if ($producto) {
            http_response_code(200);
            echo json_encode($producto);
        } else {
            http_response_code(404); // Not Found
            echo json_encode(['error' => 'Producto no encontrado.']);
        }
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => 'Error en la consulta: ' . $e->getMessage()]);
    }
}

/**
 * Maneja la lógica de actualización de productos (Escritura).
 * @param PDO $pdo El objeto de conexión a la base de datos.
 */
function handlePost($pdo) {
    $data = json_decode(file_get_contents('php://input'), true);

    // Validación de datos de entrada
    if (!isset($data['ProductoID']) || empty(trim($data['NombreProducto']))) {
        http_response_code(400);
        echo json_encode(['error' => 'El ID y el Nombre del Producto son obligatorios.']);
        return;
    }

    $sql = "UPDATE Productos_PB SET
                NombreProducto = :nombre,
                Precio = :precio,
                Stock = :stock,
                Descripcion = :descripcion,
                CategoriaID = :categoria,
                ProveedorID = :proveedor
            WHERE
                ProductoID = :id";

    try {
        $stmt = $pdo->prepare($sql);

        // Bind de parámetros
        $stmt->bindParam(':id', $data['ProductoID'], PDO::PARAM_INT);
        $stmt->bindParam(':nombre', $data['NombreProducto'], PDO::PARAM_STR);
        $stmt->bindParam(':precio', $data['Precio']);
        $stmt->bindParam(':stock', $data['Stock'], PDO::PARAM_INT);
        $stmt->bindParam(':descripcion', $data['Descripcion'], PDO::PARAM_STR);

        // Lógica crítica: Manejar campos vacíos como NULL para las FKs
        $categoriaID = !empty($data['CategoriaID']) ? $data['CategoriaID'] : null;
        $proveedorID = !empty($data['ProveedorID']) ? $data['ProveedorID'] : null;

        $stmt->bindParam(':categoria', $categoriaID, $categoriaID === null ? PDO::PARAM_NULL : PDO::PARAM_INT);
        $stmt->bindParam(':proveedor', $proveedorID, $proveedorID === null ? PDO::PARAM_NULL : PDO::PARAM_INT);

        $stmt->execute();

        if ($stmt->rowCount() > 0) {
            http_response_code(200);
            echo json_encode(['success' => 'Producto actualizado correctamente.']);
        } else {
            http_response_code(200); // También es un éxito, aunque no se haya cambiado nada
            echo json_encode(['info' => 'No se realizaron cambios o el producto no existe.']);
        }
    } catch (PDOException $e) {
        http_response_code(500);
        echo json_encode(['error' => 'Error al actualizar el producto: ' . $e->getMessage()]);
    }
}
?>