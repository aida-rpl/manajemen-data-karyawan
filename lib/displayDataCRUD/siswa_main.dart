import 'package:flutter/material.dart';
import 'package:projek_1_aidakeke/displayDataCRUD/siswa_model.dart';

void main() {
  runApp(const MaterialApp(home: DataCRUD()));
}

//HALAMAN UTAMA
class DataCRUD extends StatelessWidget {
  const DataCRUD({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Data Siswa",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 248, 154, 209),
        ),
        useMaterial3: true,
      ),
      home: DataSiswa(),
    );
  }
}

//HALAMAN DATA SISWA
class DataSiswa extends StatefulWidget {
  const DataSiswa({super.key});

  @override
  State<DataSiswa> createState() => _DataSiswaState();
}

class _DataSiswaState extends State<DataSiswa> {
  final formKey = GlobalKey<FormState>();

  //Menyimpan data siswa sementara
  final List<Siswa> daftarSiswa = [];

  //controller
  final TextEditingController ctrlNama = TextEditingController();
  final TextEditingController ctrlKelas = TextEditingController();
  final TextEditingController ctrlJurusan = TextEditingController();
  final TextEditingController ctrlSekolah = TextEditingController();
  final TextEditingController ctrlAlamat = TextEditingController();

  @override
  void dispose() {
    //dispose controller
    ctrlNama.dispose();
    ctrlKelas.dispose();
    ctrlJurusan.dispose();
    ctrlSekolah.dispose();
    ctrlAlamat.dispose();
    super.dispose();
  }

  //fungsi membersihkan form
  void resetForm() {
    ctrlNama.clear();
    ctrlKelas.clear();
    ctrlJurusan.clear();
    ctrlSekolah.clear();
    ctrlAlamat.clear();
  }

  //create dan update
  void tampilForm(int? index) {
    resetForm();

    //jika index ada, berarti update
    if (index != null) {
      final siswa = daftarSiswa[index];
      ctrlNama.text = siswa.nama;
      ctrlKelas.text = siswa.kelas;
      ctrlJurusan.text = siswa.jurusan;
      ctrlSekolah.text = siswa.sekolah;
      ctrlAlamat.text = siswa.alamat;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(index == null ? 'Tambah Data Siswa' : 'Edit Data Siswa'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //5 Form Field
                  TextFormField(
                    controller: ctrlNama,
                    decoration: InputDecoration(
                      labelText: 'Nama',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlKelas,
                    decoration: InputDecoration(
                      labelText: 'Kelas',
                      prefixIcon: Icon(Icons.class_),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kelas Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlJurusan,
                    decoration: InputDecoration(
                      labelText: 'Jurusan',
                      prefixIcon: Icon(Icons.code),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Jurusan Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlSekolah,
                    decoration: InputDecoration(
                      labelText: 'Sekolah',
                      prefixIcon: Icon(Icons.school),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Sekolah Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlAlamat,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Alamat',
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Alamat Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                //validasi form
                if (!formKey.currentState!.validate()) {
                  return;
                }

                setState(() {
                  final siswaBaru = Siswa(
                    nama: ctrlNama.text.trim(),
                    kelas: ctrlKelas.text.trim(),
                    jurusan: ctrlJurusan.text.trim(),
                    sekolah: ctrlSekolah.text.trim(),
                    alamat: ctrlAlamat.text.trim(),
                  );

                  if (index == null) {
                    //tambah data (create)
                    daftarSiswa.add(siswaBaru);
                  } else {
                    //ubah data (update)
                    daftarSiswa[index] = siswaBaru;
                  }
                }); //jika index null, berarti create

                Navigator.pop(dialogContext);
              },
              child: Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  //delete data
  void hapusData(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Hapus Data'),
          content: Text('Apakah Anda yakin ingin menghapus data ini?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 240, 79, 240),
                foregroundColor: Color.fromARGB(255, 191, 110, 211),
              ),
              onPressed: () {
                setState(() {
                  daftarSiswa.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Data Siswa")),
      body: daftarSiswa.isEmpty
          ? Center(child: Text("Tidak ada data siswa"))
          : ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: daftarSiswa.length,
              itemBuilder: (context, index) {
                final siswa = daftarSiswa[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(child: Icon(Icons.person)),
                            SizedBox(width: 12),
                            Expanded(child: Text(siswa.nama)),
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: () {
                                tampilForm(index);
                              },
                              icon: Icon(Icons.edit, color: Colors.blue),
                            ),
                            IconButton(
                              tooltip: 'Hapus',
                              onPressed: () {
                                hapusData(index);
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                        Divider(),
                        _itemDetail('Kelas', siswa.kelas),
                        _itemDetail('Sekolah', siswa.sekolah),
                        _itemDetail('Alamat', siswa.alamat),
                      ],
                    ),
                  ),
                );
              },
            ),
      //tombol tambah data
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilForm(null),
        label: Text('Tambah Data'),
        icon: Icon(Icons.add),
      ),
    );
  }
}

//widget menampilkan detail data siswa
Widget _itemDetail(String label, String value) {
  return Padding(
    padding: EdgeInsetsGeometry.all(4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 75, child: Text('$label:')),
        Expanded(child: Text(value)),
      ],
    ),
  );
}
