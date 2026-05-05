<?php
require_once 'koneksi.php';

$id = $_GET['id'] ?? null;
$search = $_GET['search'] ?? null;

if ($id) {
    $sql = "SELECT * FROM siswa WHERE id = " . intval($id);
    $result = $conn->query($sql);
    if ($result->num_rows > 0) {
        echo json_encode(["success" => true, "data" => $result->fetch_assoc()]);
    } else {
        echo json_encode(["success" => false, "message" => "Data tidak ditemukan"]);
    }
} else {
    $sql = "SELECT * FROM siswa";
    if ($search) {
        $search = $conn->real_escape_string($search);
        $sql .= " WHERE nama LIKE '%$search%' OR nis LIKE '%$search%' OR kelas LIKE '%$search%'";
    }
    $sql .= " ORDER BY created_at DESC";
    $result = $conn->query($sql);
    $siswa = [];
    while ($row = $result->fetch_assoc()) {
        $siswa[] = $row;
    }
    echo json_encode(["success" => true, "data" => $siswa, "total" => count($siswa)]);
}
$conn->close();
?>