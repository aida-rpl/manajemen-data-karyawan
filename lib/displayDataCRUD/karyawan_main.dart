import 'package:flutter/material.dart';
import 'package:projek_1_aidakeke/displayDataCRUD/karyawan_model.dart';

void main() {
  runApp(const MaterialApp(home: DataCRUD()));
}

//HALAMAN UTAMA
class DataCRUD extends StatelessWidget {
  const DataCRUD({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Data Karyawan",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 173, 255, 248),
        ),
        useMaterial3: true,
      ),
      home: DataKaryawan(),
    );
  }
}

//HALAMAN DATA SISWA
class DataKaryawan extends StatefulWidget {
  const DataKaryawan({super.key});

  @override
  State<DataKaryawan> createState() => _DataKaryawanState();
}

class _DataKaryawanState extends State<DataKaryawan> {
  final formKey = GlobalKey<FormState>();

  //Menyimpan data siswa sementara
  final List<Karyawan> daftarKaryawan = [];

  //controller
  final TextEditingController ctrlNama = TextEditingController();
  final TextEditingController ctrlJeniskelamin = TextEditingController();
  final TextEditingController ctrlDepartemen = TextEditingController();
  final TextEditingController ctrlJabatan = TextEditingController();
  final TextEditingController ctrlAlamat = TextEditingController();
  final TextEditingController ctrlTempatlahir = TextEditingController();
  final TextEditingController ctrlEmail = TextEditingController();

  @override
  void dispose() {
    //dispose controller
    ctrlNama.dispose();
    ctrlJeniskelamin.dispose();
    ctrlDepartemen.dispose();
    ctrlJabatan.dispose();
    ctrlAlamat.dispose();
    ctrlTempatlahir.dispose();
    ctrlEmail.dispose();
    super.dispose();
  }

  //fungsi membersihkan form
  void resetForm() {
    ctrlNama.clear();
    ctrlJeniskelamin.clear();
    ctrlDepartemen.clear();
    ctrlJabatan.clear();
    ctrlAlamat.clear();
    ctrlTempatlahir.clear();
    ctrlEmail.clear();
  }

  //create dan update
  void tampilForm(int? index) {
    resetForm();

    //jika index ada, berarti update
    if (index != null) {
      final karyawan = daftarKaryawan[index];
      ctrlNama.text = karyawan.nama;
      ctrlJeniskelamin.text = karyawan.jeniskelamin;
      ctrlDepartemen.text = karyawan.departemen;
      ctrlJabatan.text = karyawan.jabatan;
      ctrlAlamat.text = karyawan.alamat;
      ctrlTempatlahir.text = karyawan.tempatlahir;
      ctrlEmail.text = karyawan.email;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            index == null ? 'Tambah Data Karyawan' : 'Edit Data Karyawan',
          ),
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
                    controller: ctrlJeniskelamin,
                    decoration: InputDecoration(
                      labelText: 'Jenis Kelamin',
                      prefixIcon: Icon(Icons.wc),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Jenis Kelamin Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlDepartemen,
                    decoration: InputDecoration(
                      labelText: 'Departemen',
                      prefixIcon: Icon(Icons.business),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Departemen Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlJabatan,
                    decoration: InputDecoration(
                      labelText: 'Jabatan',
                      prefixIcon: Icon(Icons.work),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Jabatan Tidak Boleh Kosong';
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
                  TextFormField(
                    controller: ctrlTempatlahir,
                    decoration: InputDecoration(
                      labelText: 'Tempat Lahir',
                      prefixIcon: Icon(Icons.location_city),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Tempat Lahir Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlEmail,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Email Tidak Boleh Kosong';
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
                  final karyawanBaru = Karyawan(
                    nama: ctrlNama.text.trim(),
                    jeniskelamin: ctrlJeniskelamin.text.trim(),
                    departemen: ctrlDepartemen.text.trim(),
                    jabatan: ctrlJabatan.text.trim(),
                    alamat: ctrlAlamat.text.trim(),
                    tempatlahir: ctrlTempatlahir.text.trim(),
                    email: ctrlEmail.text.trim(),
                  );

                  if (index == null) {
                    //tambah data (create)
                    daftarKaryawan.add(karyawanBaru);
                  } else {
                    //ubah data (update)
                    daftarKaryawan[index] = karyawanBaru;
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
                backgroundColor: Color.fromARGB(255, 173, 255, 248),
                foregroundColor: Color.fromARGB(200, 3, 3, 3),
              ),
              onPressed: () {
                setState(() {
                  daftarKaryawan.removeAt(index);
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
      backgroundColor: const Color.fromARGB(255, 174, 241, 236),
      appBar: AppBar(
        title: Text("Data Karyawan"),
        backgroundColor: const Color.fromARGB(255, 174, 241, 236),
        centerTitle: true,
      ),
      body: daftarKaryawan.isEmpty
          ? Center(child: Text("Tidak ada data Karyawan"))
          : ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: daftarKaryawan.length,
              itemBuilder: (context, index) {
                final karyawan = daftarKaryawan[index];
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
                            Expanded(child: Text(karyawan.nama)),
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
                        _itemDetail('Nama', karyawan.nama),
                        _itemDetail('Jenis Kelamin', karyawan.jeniskelamin),
                        _itemDetail('Departemen', karyawan.departemen),
                        _itemDetail('Jabatan', karyawan.jabatan),
                        _itemDetail('Alamat', karyawan.alamat),
                        _itemDetail('Tempat Lahir', karyawan.tempatlahir),
                        _itemDetail('Email', karyawan.email),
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
        SizedBox(width: 120, child: Text('$label:')),
        Expanded(child: Text(value)),
      ],
    ),
  );
}
