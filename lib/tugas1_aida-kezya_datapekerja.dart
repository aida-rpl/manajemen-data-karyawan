import 'package:flutter/material.dart';
void main() {
  runApp(BelajarWidget5());
}
class BelajarWidget5 extends StatelessWidget {
  final List<DataPekerja> Pekerja = [
    DataPekerja(nama: 'Kezya Indah Pratika Fitri', bidang: 'Sebagai Siswi', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Nor Aida', bidang: 'Sebagai Siswi', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Drs.Bambang Setiyono', bidang: 'Sebagai Kepala Sekolah', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Sri Suryati', bidang: 'Sebagai Guru Pengajar Matematika', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Dwi Wahyuning', bidang: 'Sebagai Guru Pengajar IPAS', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Novindi Dela Sofira', bidang: 'Sebagai Guru Pengajar KWU Non Produktif', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Viki Marta Tifani', bidang: 'Sebagai Guru Pengajar KWU Produktif', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Faiq Aulia Asmidha', bidang: 'Sebagai Guru Pengajar PJOK', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Stefanus Serianto', bidang: 'Sebagai Guru Pengajar Bahasa Jawa', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Bayu Rojab Krisnawan', bidang: 'Sebagai Guru Pengajar Teknik Permesinan', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Iwan Majid', bidang: 'Sebagai Guru Pengajar PTGM', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Indriani', bidang: 'Sebagai Guru Pengajar PPKN', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Joko Purnomo ', bidang: 'Sebagai Guru Pengajar PPD & PW', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Yekti Nugroho', bidang: 'Sebagai Guru Pengajar Sejarah', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Agus Masalik', bidang: 'Sebagai Guru Pengajar Pendidikan Agama Islam', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Nurul Fitrah Rahmadani ', bidang: 'Sebagai Guru Pengajar PPB', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Pradana Yudi Prasetiyo', bidang: 'Sebagai Guru Pengajar Bahasa Jepang', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Lestari Widodo', bidang: 'Sebagai Guru Pengajar Seni Budaya', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Oni Budi Setiyono', bidang: 'Sebagai Guru Pengajar Mulok Produktif', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Syafira Yaumi Khoirun Annisa', bidang: 'Sebagai Guru Pengajar Bahasa Inggris', tempat: 'Di SMK PGRI Wlingi'),
    DataPekerja(nama: 'Sri Hartutik', bidang: 'Sebagai Guru Pengajar Bahasa Indonesia', tempat: 'Di SMK PGRI Wlingi'),
  ];
  
  //---- BATAS INISIALISASI ----//
  BelajarWidget5({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: Colors.pink,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Data Pekerja'),
        ),
        body: ListView.builder(
          itemCount: Pekerja.length,
          itemBuilder: (context, index) {
            //mengambil data dari 'siswa' sesuai urutan
            final pekerja = Pekerja[index];

            //tampilan data 'siswa'
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              elevation: 2,
              color: Colors.blue,
              child: ListTile(
                title: Text(pekerja.nama),
                subtitle: Text(' ${pekerja.bidang} - ${pekerja.tempat}'),
              ),
            );
          },
        ),
      ),
    );
  }
}

//Class Model
class DataPekerja {
  final String nama;
  final String bidang;
  final String tempat;

  //Constructor
  DataPekerja({required this.nama, required this.bidang, required this.tempat});
}
