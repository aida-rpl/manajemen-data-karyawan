import 'package:flutter/material.dart';

class TabRadio extends StatelessWidget {
  final List<DataRadio> radio = [
    DataRadio(
    nama: 'Radio A',
    merk: 'Polytron',
    tipe: 'Radio FM',
    koneksi: 'Bluetooth',
    warna: 'Hitam'
    ),
    DataRadio(
    nama: 'Radio B',
    merk: 'Sony',
    tipe: 'Radio AM/FM',
    koneksi: 'Bluetooth',
    warna: 'Putih'
    ),
    DataRadio(
    nama: 'Radio C',
    merk: 'Panasonic',
    tipe: 'Radio FM',
    koneksi: 'USB',
    warna: 'Hitam'
    ),
    DataRadio(
    nama: 'Radio D',
    merk: 'Philips',
    tipe: 'Radio AM/FM',
    koneksi: 'Bluetooth',
    warna: 'Merah'
    ),
    DataRadio(
    nama: 'Radio E',
    merk: 'Sharp',
    tipe: 'Radio FM',
    koneksi: 'USB',
    warna: 'Biru'
    ),
    DataRadio(
    nama: 'Radio F',
    merk: 'JBL',
    tipe: 'Radio Portable',
    koneksi: 'Bluetooth',
    warna: 'Hitam'
    ),
    DataRadio(
    nama: 'Radio G',
    merk: 'Sanken',
    tipe: 'Radio FM',
    koneksi: 'USB',
    warna: 'Abu-abu'
    ),
    DataRadio(
    nama: 'Radio H',
    merk: 'Toshiba',
    tipe: 'Radio AM/FM',
    koneksi: 'Bluetooth',
    warna: 'Putih'
    ),
    DataRadio(
    nama: 'Radio I',
    merk: 'Advance',
    tipe: 'Radio Portable',
    koneksi: 'USB',
    warna: 'Cokelat'
    ),
    DataRadio(
    nama: 'Radio J',
    merk: 'Advan',
    tipe: 'Radio FM',
    koneksi: 'Bluetooth',
    warna: 'Hijau'
    ),
  ];

  //---- BATAS INISIALISASI ----//
  TabRadio({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: radio.length,
      itemBuilder: (context, index) {
        //mengambil data dari 'siswa' sesuai urutan
        final pc = radio[index];

        //tampilan data 'siswa'
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 10,
          color: Colors.blue,
          child: ListTile(
            title: Text(pc.nama),
            subtitle: Text('merk: ${pc.merk}'),
            onTap: () {
              void_alertDialog(
                context,
                pc.nama,
                pc.merk,
                pc.tipe,
                pc.koneksi,
                pc.warna,
              );
            },
          ),
        );
      },
    );
  }
}

//Class Model
class DataRadio {
  final String nama;
  final String merk;
  final String tipe;
  final String koneksi;
  final String warna;
  //Constructor
  DataRadio({
    required this.nama,
    required this.merk,
    required this.tipe,
    required this.koneksi,
    required this.warna,
  });
}

// Alert Dialog data
void_alertDialog(
  BuildContext context,
  String nama,
  String merk,
  String tipe,
  String koneksi,
  String warna,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Detail Radio'),
        content: Text('${nama} ada radio , dengan merk ${merk}'),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Tutup'),
          ),
        ],
      );
    },
  );
}
