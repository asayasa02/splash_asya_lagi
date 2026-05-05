<?php
require_once 'koneksi.php';

$data = json_decode(file_get_contents("php://input"), true);
$id = intval($data['id'] ?? $_GET['id'] ?? 0);

if ($id == 0) {
    echo json_encode(["success" => false, "message" => "ID tidak valid!"]);
    exit();
}

$sql = "DELETE FROM siswa WHERE id = $id";
if ($conn->query($sql)) {
    if ($conn->affected_rows > 0) {
        echo json_encode(["success" => true, "message" => "Data berhasil dihapus!"]);
    } else {
        echo json_encode(["success" => false, "message" => "Data tidak ditemukan!"]);
    }
} else {
    echo json_encode(["success" => false, "message" => "Gagal: " . $conn->error]);
}
$conn->close();
?>