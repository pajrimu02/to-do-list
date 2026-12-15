import 'package:flutter/material.dart';

class PageBeranda extends StatefulWidget {
  const PageBeranda({super.key});

  @override
  State<PageBeranda> createState() => _PageBerandaState();
}

class _PageBerandaState extends State<PageBeranda> {
  final TextEditingController tugasController = TextEditingController();

  List<Map<String, dynamic>> daftarTugas = [];

  // Fungsi tambah tugas
  void tambahTugas() {
    if (tugasController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tugas tidak boleh kosong!')),
      );
      return;
    }

    setState(() {
      daftarTugas.add({
        'nama': tugasController.text.trim(),
        'selesai': false,
      });

      tugasController.clear();
    });
  }

  // Fungsi hapus tugas
  void hapusTugas(int index) {
    setState(() {
      daftarTugas.removeAt(index);
    });
  }

  @override
  void dispose() {
    tugasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'To-Do List',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              'Daftar Kegiatan Saya',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Form tambah tugas
            TextField(
              controller: tugasController,
              decoration: InputDecoration(
                hintText: 'Masukkan tugas...',
                prefixIcon: const Icon(Icons.edit),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onSubmitted: (_) => tambahTugas(),
            ),

            const SizedBox(height: 12),

            // Tombol tambah
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: tambahTugas,
                icon: const Icon(Icons.add),
                label: const Text('Tambah Tugas'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(14),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Daftar tugas
            Expanded(
              child: daftarTugas.isEmpty
                  ? const Center(
                      child: Text(
                        'Belum ada tugas.',
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: daftarTugas.length,
                      itemBuilder: (context, index) {
                        return Card(
                          child: ListTile(
                            leading: Checkbox(
                              value: daftarTugas[index]['selesai'],
                              onChanged: (value) {
                                setState(() {
                                  daftarTugas[index]['selesai'] = value!;
                                });
                              },
                            ),

                            title: Text(
                              daftarTugas[index]['nama'],
                              style: TextStyle(
                                decoration:
                                    daftarTugas[index]['selesai']
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                color: daftarTugas[index]['selesai']
                                    ? Colors.grey
                                    : Colors.black,
                              ),
                            ),

                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                              onPressed: () => hapusTugas(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}