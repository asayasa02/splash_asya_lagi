<?php
require_once 'koneksi.php';

$data = json_decode(file_get_contents("php://input"), true);
if (!$data) {
    echo json_encode(["success" => false, "message" => "Data tidak valid!"]);
    exit();
}

$id = intval($data['id'] ?? 0);
$nis = $conn->real_escape_string($data['nis'] ?? '');
$nama = $conn->real_escape_string($data['nama'] ?? '');
$jenis_kelamin = $conn->real_escape_string($data['jenis_kelamin'] ?? '');
$tempat_lahir = $conn->real_escape_string($data['tempat_lahir'] ?? '');
$tanggal_lahir = $conn->real_escape_string($data['tanggal_lahir'] ?? '');
$alamat = $conn->real_escape_string($data['alamat'] ?? '');
$no_telepon = $conn->real_escape_string($data['no_telepon'] ?? '');
$email = $conn->real_escape_string($data['email'] ?? '');
$kelas = $conn->real_escape_string($data['kelas'] ?? '');

if ($id == 0) {
    echo json_encode(["success" => false, "message" => "ID tidak valid!"]);
    exit();
}

$cek = $conn->query("SELECT id FROM siswa WHERE nis = '$nis' AND id != $id");
if ($cek->num_rows > 0) {
    echo json_encode(["success" => false, "message" => "NIS sudah digunakan siswa lain!"]);
    exit();
}

$sql = "UPDATE siswa SET nis='$nis', nama='$nama', jenis_kelamin='$jenis_kelamin', 
        tempat_lahir='$tempat_lahir', tanggal_lahir='$tanggal_lahir', alamat='$alamat', 
        no_telepon='$no_telepon', email='$email', kelas='$kelas' WHERE id=$id";

if ($conn->query($sql)) {
    echo json_encode(["success" => true, "message" => "Data siswa berhasil diperbarui!"]);
} else {
    echo json_encode(["success" => false, "message" => "Gagal: " . $conn->error]);
}
$conn->close();
?>