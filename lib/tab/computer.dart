import 'package:flutter/material.dart';

class Computer extends StatelessWidget {
  final List<DataComputer> computer = [
    DataComputer(
      nama: 'PC Gaming A',
      sistem: 'Windows 11 pro',
      ram: '32GB',
      penyimpanan: 'SSD 1TB',
      prosesor: 'Reyzen 9 9780x',
    ),
    DataComputer(
      nama: 'PC Gaming B',
      sistem: 'Windows 11 Home',
      ram: '16GB',
      penyimpanan: 'SSD 512GB',
      prosesor: 'Core i5-13400F',
    ),
    DataComputer(
      nama: 'PC Gaming C',
      sistem: 'Windows 11 Pro',
      ram: '32GB',
      penyimpanan: 'SSD 1TB',
      prosesor: 'Core i7-13700K',
    ),
    DataComputer(
      nama: 'PC Gaming D',
      sistem: 'Windows 10 Pro',
      ram: '16GB',
      penyimpanan: 'SSD 512GB',
      prosesor: 'Ryzen 5 5600X',
    ),
    DataComputer(
      nama: 'PC Gaming E',
      sistem: 'Windows 11 Pro',
      ram: '64GB',
      penyimpanan: 'SSD 2TB',
      prosesor: 'Ryzen 9 7950X',
    ),
    DataComputer(
      nama: 'PC Gaming F',
      sistem: 'Windows 11 Home',
      ram: '16GB',
      penyimpanan: 'SSD 1TB',
      prosesor: 'Core i5-12400F',
    ),
    DataComputer(
      nama: 'PC Gaming G',
      sistem: 'Windows 11 Pro',
      ram: '32GB',
      penyimpanan: 'SSD 1TB',
      prosesor: 'Ryzen 7 7700X',
    ),
    DataComputer(
      nama: 'PC Gaming H',
      sistem: 'Windows 10 Pro',
      ram: '8GB',
      penyimpanan: 'SSD 512GB',
      prosesor: 'Core i3-12100F',
    ),
    DataComputer(
      nama: 'PC Gaming I',
      sistem: 'Windows 11 Pro',
      ram: '32GB',
      penyimpanan: 'SSD 2TB',
      prosesor: 'Core i9-13900K',
    ),
    DataComputer(
      nama: 'PC Gaming J',
      sistem: 'Windows 11 Home',
      ram: '16GB',
      penyimpanan: 'SSD 1TB',
      prosesor: 'Ryzen 5 7600X',
    ),
  ];

  //---- BATAS INISIALISASI ----//
  Computer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: computer.length,
      itemBuilder: (context, index) {
        //mengambil data dari 'siswa' sesuai urutan
        final pc = computer[index];

        //tampilan data 'siswa'
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 10,
          color: Colors.blue,
          child: ListTile(
            title: Text(pc.nama),
            subtitle: Text('Sistem: ${pc.sistem}'),
            onTap: () {
              void_alertDialog(
                context,
                pc.nama,
                pc.sistem,
                pc.ram,
                pc.penyimpanan,
                pc.prosesor,
              );
            },
          ),
        );
      },
    );
  }
}

//Class Model
class DataComputer {
  final String nama;
  final String sistem;
  final String ram;
  final String penyimpanan;
  final String prosesor;
  //Constructor
  DataComputer({
    required this.nama,
    required this.sistem,
    required this.ram,
    required this.penyimpanan,
    required this.prosesor,
  });
}

// Alert Dialog data
void_alertDialog(
  BuildContext context,
  String nama,
  String sistem,
  String ram,
  String penyimpanan,
  String prosesor,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Detail Computer'),
        content: Text('${nama} ada computer Gaming , dengan sistem ${sistem}'),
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
