import 'package:flutter/material.dart';

class Smartphone extends StatelessWidget {
  final List<DataSmartphone> smartphone = [
    DataSmartphone(
    nama: 'Smartphone A',
    merk: 'Samsung',
    sistem: 'Android 15',
    ram: '8GB',
    penyimpanan: '256GB'
    ),
    DataSmartphone(
    nama: 'Smartphone B',
    merk: 'Xiaomi',
    sistem: 'Android 14',
    ram: '8GB',
    penyimpanan: '128GB'
    ),
    DataSmartphone(
    nama: 'Smartphone C',
    merk: 'iPhone',
    sistem: 'iOS 18',
    ram: '8GB',
    penyimpanan: '256GB'
    ),
    DataSmartphone(
    nama: 'Smartphone D',
    merk: 'OPPO',
    sistem: 'Android 15',
    ram: '12GB',
    penyimpanan: '256GB'
    ),
    DataSmartphone(
    nama: 'Smartphone E',
    merk: 'Vivo',
    sistem: 'Android 14',
    ram: '8GB',
    penyimpanan: '256GB'
    ),
    DataSmartphone(
    nama: 'Smartphone F',
    merk: 'Realme',
    sistem: 'Android 15',
    ram: '12GB',
    penyimpanan: '512GB'
    ),
    DataSmartphone(
    nama: 'Smartphone G',
    merk: 'Infinix',
    sistem: 'Android 14',
    ram: '8GB',
    penyimpanan: '256GB'
    ),
    DataSmartphone(
    nama: 'Smartphone H',
    merk: 'ASUS',
    sistem: 'Android 15',
    ram: '16GB',
    penyimpanan: '512GB'
    ),
    DataSmartphone(
    nama: 'Smartphone I',
    merk: 'OnePlus',
    sistem: 'Android 15',
    ram: '12GB',
    penyimpanan: '256GB'
    ),
    DataSmartphone(
    nama: 'Smartphone J',
    merk: 'Google Pixel',
    sistem: 'Android 15',
    ram: '12GB',
    penyimpanan: '256GB'
    ),
  ];

  //---- BATAS INISIALISASI ----//
  Smartphone({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: smartphone.length,
      itemBuilder: (context, index) {
        //mengambil data dari 'siswa' sesuai urutan
        final pc = smartphone[index];

        //tampilan data 'siswa'
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 10,
          color: Colors.blue,
          child: ListTile(
            title: Text(pc.nama),
            subtitle: Text('Merk: ${pc.merk}'),
            onTap: () {
              void_alertDialog(
                context,
                pc.nama,
                pc.merk,
                pc.sistem,
                pc.ram,
                pc.penyimpanan,
              );
            },
          ),
        );
      },
    );
  }
}

//Class Model
class DataSmartphone {
  final String nama;
  final String merk;
  final String sistem;
  final String ram;
  final String penyimpanan;
  //Constructor
  DataSmartphone({
    required this.nama,
    required this.merk,
    required this.sistem,
    required this.ram,
    required this.penyimpanan,
  });
}

// Alert Dialog data
void_alertDialog(
  BuildContext context,
  String nama,
  String merk,
  String sistem,
  String ram,
  String penyimpanan,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Detail Smartphone'),
        content: Text('${nama} ada smartphone , dengan merk ${merk}'),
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
