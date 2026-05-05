import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:animate_do/animate_do.dart';
import '../models/siswa.dart';
import '../services/api_service.dart';

class TambahSiswaScreen extends StatefulWidget {
  final Siswa? siswa;

  const TambahSiswaScreen({super.key, this.siswa});

  @override
  State<TambahSiswaScreen> createState() => _TambahSiswaScreenState();
}

class _TambahSiswaScreenState extends State<TambahSiswaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nisController = TextEditingController();
  final _namaController = TextEditingController();
  final _tempatLahirController = TextEditingController();
  final _tanggalLahirController = TextEditingController();
  final _alamatController = TextEditingController();
  final _noTeleponController = TextEditingController();
  final _emailController = TextEditingController();

  String _jenisKelamin = 'Laki-laki';
  String _kelas = 'X-A';
  DateTime? _selectedDate;
  bool _isLoading = false;
  bool get _isEditing => widget.siswa != null;

  final List<String> _kelasList = [
    'X-A', 'X-B', 'X-C', 'X-D',
    'XI-A', 'XI-B', 'XI-C', 'XI-D',
    'XII-A', 'XII-B', 'XII-C', 'XII-D',
  ];

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _populateForm();
    }
  }

  void _populateForm() {
    final s = widget.siswa!;
    _nisController.text = s.nis;
    _namaController.text = s.nama;
    _jenisKelamin = s.jenisKelamin;
    _tempatLahirController.text = s.tempatLahir;
    _tanggalLahirController.text = s.tanggalLahir;
    _alamatController.text = s.alamat;
    _noTeleponController.text = s.noTelepon;
    _emailController.text = s.email;
    _kelas = s.kelas;
    try {
      _selectedDate = DateFormat('yyyy-MM-dd').parse(s.tanggalLahir);
    } catch (_) {}
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime(2008, 1, 1),
      firstDate: DateTime(1990),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF6C63FF),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _tanggalLahirController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final siswa = Siswa(
      id: widget.siswa?.id,
      nis: _nisController.text.trim(),
      nama: _namaController.text.trim(),
      jenisKelamin: _jenisKelamin,
      tempatLahir: _tempatLahirController.text.trim(),
      tanggalLahir: _tanggalLahirController.text.trim(),
      alamat: _alamatController.text.trim(),
      noTelepon: _noTeleponController.text.trim(),
      email: _emailController.text.trim(),
      kelas: _kelas,
    );

    Map<String, dynamic> result;
    if (_isEditing) {
      result = await ApiService.updateSiswa(siswa);
    } else {
      result = await ApiService.createSiswa(siswa);
    }

    setState(() => _isLoading = false);

    if (mounted) {
      if (result['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle, color: Colors.white),
                const SizedBox(width: 12),
                Text(result['message'] ?? 'Berhasil!'),
              ],
            ),
            backgroundColor: Colors.green.shade400,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(child: Text(result['message'] ?? 'Gagal!')),
              ],
            ),
            backgroundColor: Colors.red.shade400,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _nisController.dispose();
    _namaController.dispose();
    _tempatLahirController.dispose();
    _tanggalLahirController.dispose();
    _alamatController.dispose();
    _noTeleponController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5FA),
      appBar: AppBar(
        title: Text(
          _isEditing ? 'Edit Siswa' : 'Tambah Siswa',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header card
              FadeInDown(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF6C63FF), Color(0xFF3F3D9E)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x4D6C63FF), // 30%
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0x33FFFFFF), // 20% white
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          _isEditing
                              ? Icons.edit_note_rounded
                              : Icons.person_add_alt_1_rounded,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isEditing ? 'Edit Data Siswa' : 'Data Siswa Baru',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Lengkapi semua field yang diperlukan',
                              style: TextStyle(
                                color: Color(0xCCFFFFFF), // 80% white
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Form fields
              _buildSectionTitle('Informasi Dasar', Icons.person_rounded),
              const SizedBox(height: 12),

              FadeInUp(
                delay: const Duration(milliseconds: 100),
                child: _buildTextField(
                  controller: _nisController,
                  label: 'NIS (Nomor Induk Siswa)',
                  icon: Icons.badge_rounded,
                  keyboardType: TextInputType.number,
                  validator: (v) => v == null || v.isEmpty ? 'NIS wajib diisi' : null,
                ),
              ),
              const SizedBox(height: 14),

              FadeInUp(
                delay: const Duration(milliseconds: 200),
                child: _buildTextField(
                  controller: _namaController,
                  label: 'Nama Lengkap',
                  icon: Icons.person_outline_rounded,
                  validator: (v) => v == null || v.isEmpty ? 'Nama wajib diisi' : null,
                ),
              ),
              const SizedBox(height: 14),

              FadeInUp(
                delay: const Duration(milliseconds: 300),
                child: _buildDropdownField(
                  label: 'Jenis Kelamin',
                  icon: Icons.wc_rounded,
                  value: _jenisKelamin,
                  items: ['Laki-laki', 'Perempuan'],
                  onChanged: (v) => setState(() => _jenisKelamin = v!),
                ),
              ),
              const SizedBox(height: 14),

              FadeInUp(
                delay: const Duration(milliseconds: 400),
                child: _buildDropdownField(
                  label: 'Kelas',
                  icon: Icons.class_rounded,
                  value: _kelas,
                  items: _kelasList,
                  onChanged: (v) => setState(() => _kelas = v!),
                ),
              ),
              const SizedBox(height: 24),

              _buildSectionTitle('Data Kelahiran', Icons.cake_rounded),
              const SizedBox(height: 12),

              FadeInUp(
                delay: const Duration(milliseconds: 500),
                child: _buildTextField(
                  controller: _tempatLahirController,
                  label: 'Tempat Lahir',
                  icon: Icons.location_city_rounded,
                  validator: (v) => v == null || v.isEmpty ? 'Tempat lahir wajib diisi' : null,
                ),
              ),
              const SizedBox(height: 14),

              FadeInUp(
                delay: const Duration(milliseconds: 600),
                child: _buildTextField(
                  controller: _tanggalLahirController,
                  label: 'Tanggal Lahir',
                  icon: Icons.calendar_today_rounded,
                  readOnly: true,
                  onTap: _selectDate,
                  validator: (v) => v == null || v.isEmpty ? 'Tanggal lahir wajib diisi' : null,
                ),
              ),
              const SizedBox(height: 24),

              _buildSectionTitle('Kontak & Alamat', Icons.contact_phone_rounded),
              const SizedBox(height: 12),

              FadeInUp(
                delay: const Duration(milliseconds: 700),
                child: _buildTextField(
                  controller: _alamatController,
                  label: 'Alamat Lengkap',
                  icon: Icons.home_rounded,
                  maxLines: 3,
                  validator: (v) => v == null || v.isEmpty ? 'Alamat wajib diisi' : null,
                ),
              ),
              const SizedBox(height: 14),

              FadeInUp(
                delay: const Duration(milliseconds: 800),
                child: _buildTextField(
                  controller: _noTeleponController,
                  label: 'No. Telepon (opsional)',
                  icon: Icons.phone_rounded,
                  keyboardType: TextInputType.phone,
                ),
              ),
              const SizedBox(height: 14),

              FadeInUp(
                delay: const Duration(milliseconds: 900),
                child: _buildTextField(
                  controller: _emailController,
                  label: 'Email (opsional)',
                  icon: Icons.email_rounded,
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              const SizedBox(height: 32),

              // Submit Button
              FadeInUp(
                delay: const Duration(milliseconds: 1000),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C63FF),
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                      shadowColor: const Color(0x666C63FF), // 40%
                    ),
                    child: _isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                _isEditing ? Icons.save_rounded : Icons.add_rounded,
                                size: 22,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _isEditing ? 'Simpan Perubahan' : 'Tambah Siswa',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0x1A6C63FF), // 10%
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF6C63FF), size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D2B70),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    int maxLines = 1,
    bool readOnly = false,
    VoidCallback? onTap,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000), // ~8% grey
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        readOnly: readOnly,
        onTap: onTap,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: const Color(0xFF6C63FF)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF6C63FF), width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.red),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required IconData icon,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        onChanged: onChanged,
        items: items.map((item) {
          return DropdownMenuItem(value: item, child: Text(item));
        }).toList(),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: const Color(0xFF6C63FF)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        dropdownColor: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
    );
  }
}