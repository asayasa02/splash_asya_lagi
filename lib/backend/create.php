<?php
require_once 'koneksi.php';

$data = json_decode(file_get_contents("php://input"), true);
if (!$data) $data = $_POST;

$nis = $conn->real_escape_string($data['nis'] ?? '');
$nama = $conn->real_escape_string($data['nama'] ?? '');
$jenis_kelamin = $conn->real_escape_string($data['jenis_kelamin'] ?? '');
$tempat_lahir = $conn->real_escape_string($data['tempat_lahir'] ?? '');
$tanggal_lahir = $conn->real_escape_string($data['tanggal_lahir'] ?? '');
$alamat = $conn->real_escape_string($data['alamat'] ?? '');
$no_telepon = $conn->real_escape_string($data['no_telepon'] ?? '');
$email = $conn->real_escape_string($data['email'] ?? '');
$kelas = $conn->real_escape_string($data['kelas'] ?? '');

if (empty($nis) || empty($nama) || empty($jenis_kelamin) || empty($tempat_lahir) || empty($tanggal_lahir) || empty($alamat) || empty($kelas)) {
    echo json_encode(["success" => false, "message" => "Semua field wajib diisi!"]);
    exit();
}

$cek = $conn->query("SELECT id FROM siswa WHERE nis = '$nis'");
if ($cek->num_rows > 0) {
    echo json_encode(["success" => false, "message" => "NIS sudah terdaftar!"]);
    exit();
}

$sql = "INSERT INTO siswa (nis, nama, jenis_kelamin, tempat_lahir, tanggal_lahir, alamat, no_telepon, email, kelas) 
        VALUES ('$nis', '$nama', '$jenis_kelamin', '$tempat_lahir', '$tanggal_lahir', '$alamat', '$no_telepon', '$email', '$kelas')";

if ($conn->query($sql)) {
    echo json_encode(["success" => true, "message" => "Data siswa berhasil ditambahkan!", "id" => $conn->insert_id]);
} else {
    echo json_encode(["success" => false, "message" => "Gagal: " . $conn->error]);
}
$conn->close();
?>