<?php
//database connection
$host = "localhost";
$user = "root";
$password = "root";
$database = "BMS";

$conn = new mysqli($host, $user, $password, $database);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>
