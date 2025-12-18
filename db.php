<?php
// db.php

/**
 * Clase para manejar la conexión a la base de datos SQL Server usando PDO.
 * Sigue el patrón Singleton para asegurar una única instancia de la conexión.
 */
class Database {
    // TODO: Reemplazar con tus credenciales de SQL Server Express
    private $serverName = "localhost\\SQLEXPRESS"; // o el nombre de tu instancia
    private $dbName = "PBDemoDB2022";
    private $userName = "tu_usuario";
    private $password = "tu_contraseña";

    private static $instance = null;
    private $conn;

    /**
     * El constructor es privado para prevenir la creación de múltiples instancias.
     */
    private function __construct() {
        try {
            // Usamos el driver sqlsrv para la conexión PDO
            $dsn = "sqlsrv:server=" . $this->serverName . ";database=" . $this->dbName;
            $this->conn = new PDO($dsn, $this->userName, $this->password);

            // Configurar PDO para que lance excepciones en caso de error
            $this->conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

        } catch (PDOException $e) {
            // En un entorno de producción, registraríamos este error en un log.
            // Por ahora, terminamos la ejecución y mostramos un error genérico.
            http_response_code(500); // Internal Server Error
            die(json_encode(["error" => "Error de conexión a la base de datos: " . $e->getMessage()]));
        }
    }

    /**
     * Método estático para obtener la instancia de la conexión.
     * @return Database|null
     */
    public static function getInstance() {
        if (!self::$instance) {
            self::$instance = new Database();
        }
        return self::$instance;
    }

    /**
     * Devuelve el objeto de conexión PDO.
     * @return PDO
     */
    public function getConnection() {
        return $this->conn;
    }
}
?>