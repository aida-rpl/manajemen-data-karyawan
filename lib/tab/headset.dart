import 'package:flutter/material.dart';

class Headset extends StatelessWidget {
  final List<DataHeadset> headset = [
    DataHeadset(
    nama: 'Headset Gaming A',
    merk: 'Razer',
    tipe: 'Over-Ear',
    koneksi: 'Wireless',
    warna: 'Hitam'
    ),
    DataHeadset(
    nama: 'Headset Gaming B',
    merk: 'Logitech',
    tipe: 'Over-Ear',
    koneksi: 'USB',
    warna: 'Hitam'
    ),
    DataHeadset(
    nama: 'Headset Gaming C',
    merk: 'HyperX',
    tipe: 'Over-Ear',
    koneksi: 'Wireless',
    warna: 'Merah'
    ),
    DataHeadset(
     nama: 'Headset Gaming D',
    merk: 'Fantech',
    tipe: 'Over-Ear',
    koneksi: 'USB',
    warna: 'Putih'
    ),
    DataHeadset(
    nama: 'Headset Gaming E',
    merk: 'JBL',
    tipe: 'On-Ear',
    koneksi: 'Bluetooth',
    warna: 'Biru'
    ),
    DataHeadset(
     nama: 'Headset Gaming F',
    merk: 'Sony',
    tipe: 'Over-Ear',
    koneksi: 'Bluetooth',
    warna: 'Hitam'
    ),
    DataHeadset(
     nama: 'Headset Gaming G',
    merk: 'Sades',
    tipe: 'Over-Ear',
    koneksi: 'USB',
    warna: 'Putih'
    ),
    DataHeadset(
   nama: 'Headset Gaming H',
    merk: 'Edifier',
    tipe: 'Over-Ear',
    koneksi: 'Wireless',
    warna: 'Abu-abu'
    ),
    DataHeadset(
     nama: 'Headset Gaming I',
    merk: 'Corsair',
    tipe: 'Over-Ear',
    koneksi: 'Wireless',
    warna: 'Hitam'
    ),
    DataHeadset(
    nama: 'Headset Gaming J',
    merk: 'Vortex',
    tipe: 'On-Ear',
    koneksi: 'Bluetooth',
    warna: 'Hijau'
    ),
  ];

  //---- BATAS INISIALISASI ----//
  Headset({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: headset.length,
      itemBuilder: (context, index) {
        //mengambil data dari 'siswa' sesuai urutan
        final pc = headset[index];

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
class DataHeadset {
  final String nama;
  final String merk;
  final String tipe;
  final String koneksi;
  final String warna;
  //Constructor
  DataHeadset({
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
        title: Text('Detail Headset'),
        content: Text('${nama} ada headset , dengan merk ${merk}'),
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
