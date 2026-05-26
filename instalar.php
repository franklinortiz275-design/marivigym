<?php
// instalar.php
require_once __DIR__ . '/backend/config/database.php';

try {
    $db = Database::getInstance()->getConnection();
    
    $rutaSql = __DIR__ . DIRECTORY_SEPARATOR . 'init.sql';
    
    if (!file_exists($rutaSql)) {
        throw new Exception("El archivo 'init.sql' no se encuentra en: " . $rutaSql);
    }
    
    $sql = file_get_contents($rutaSql);
    
    if (empty(trim($sql))) {
        throw new Exception("El archivo 'init.sql' está vacío.");
    }
    
    // Ejecutar las instrucciones
    $db->exec($sql);
    
    echo "<h1>¡Éxito!</h1>";
    echo "<p>Base de datos instalada y tablas creadas correctamente.</p>";
    echo "<a href='register.html'>Ir al registro</a>";

} catch (Exception $e) {
    echo "<h1>Error en la instalación</h1>";
    echo "<p style='color:red;'>" . $e->getMessage() . "</p>";
    echo "<p>Asegúrate de que el archivo <b>init.sql</b> esté dentro de: <code>" . __DIR__ . "</code></p>";
}