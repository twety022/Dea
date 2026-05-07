import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    title: "92202075 - Form Input Lanjutan",
    home: BelajarForm(),
  ));
}

class BelajarForm extends StatefulWidget {
  const BelajarForm({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _BelajarFormState createState() => _BelajarFormState();
}

class _BelajarFormState extends State<BelajarForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Arie Gunawan - Form Input"),
      ),
      body: Form(
        key: _formKey,
        child: Container(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Input NIM
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan NIM Anda",
                  labelText: "NIM",
                  icon: Icon(Icons.key),
                ),
              ),
              // Input Nama Lengkap
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Nama Lengkap Anda",
                  labelText: "Nama Lengkap",
                  icon: Icon(Icons.people),
                ),
              ),
              // Input Tempat Lahir
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Tempat Lahir Anda",
                  labelText: "Tempat Lahir",
                  icon: Icon(Icons.home),
                ),
              ),
              // Input Tanggal Lahir
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Tanggal Lahir Anda",
                  labelText: "Tanggal Lahir",
                  icon: Icon(Icons.calendar_month),
                ),
              ),
              // Input Alamat
              TextFormField(
                decoration: const InputDecoration(
                  hintText: "Masukan Alamat Anda",
                  labelText: "Alamat",
                  icon: Icon(Icons.room),
                ),
              ),
              // Tombol Submit
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: ElevatedButton(
                  onPressed: () {
                    // Validasi akan mengembalikan true jika form valid, atau false jika tidak
                    if (_formKey.currentState!.validate()) {
                      // Proses data di sini jika valid
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Memproses Data...')),
                      );
                    }
                  },
                  child: const Text('Submit'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}