// Tugas Praktikum - Filter Search dengan setState
// Nama  : [Nama Anda]
// NIM   : [NIM Anda]

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Filter Search App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const FilterSearchPage(),
    );
  }
}

class FilterSearchPage extends StatefulWidget {
  const FilterSearchPage({super.key});

  @override
  State<FilterSearchPage> createState() => _FilterSearchPageState();
}

class _FilterSearchPageState extends State<FilterSearchPage> {
  // data mahasiswa
  final List<Map<String, String>> _allData = [
    {'nama': 'Andi Pratama', 'jurusan': 'Teknik Informatika', 'angkatan': '2022'},
    {'nama': 'Budi Santoso', 'jurusan': 'Sistem Informasi', 'angkatan': '2021'},
    {'nama': 'Citra Dewi', 'jurusan': 'Teknik Informatika', 'angkatan': '2023'},
    {'nama': 'Dian Rahayu', 'jurusan': 'Manajemen', 'angkatan': '2022'},
    {'nama': 'Eko Wijaya', 'jurusan': 'Sistem Informasi', 'angkatan': '2023'},
    {'nama': 'Fitri Handayani', 'jurusan': 'Akuntansi', 'angkatan': '2021'},
    {'nama': 'Gilang Ramadhan', 'jurusan': 'Teknik Informatika', 'angkatan': '2022'},
    {'nama': 'Hana Kusuma', 'jurusan': 'Manajemen', 'angkatan': '2023'},
    {'nama': 'Irfan Maulana', 'jurusan': 'Akuntansi', 'angkatan': '2022'},
    {'nama': 'Joko Susilo', 'jurusan': 'Sistem Informasi', 'angkatan': '2021'},
  ];

  List<Map<String, String>> _filteredData = [];
  final TextEditingController _searchController = TextEditingController();

  // filter jurusan yang dipilih
  String _selectedJurusan = 'Semua';

  final List<String> _jurusanList = [
    'Semua',
    'Teknik Informatika',
    'Sistem Informasi',
    'Manajemen',
    'Akuntansi',
  ];

  @override
  void initState() {
    super.initState();
    _filteredData = _allData; // awalnya tampilkan semua
  }

  // fungsi filter berdasarkan keyword dan jurusan
  void _filterData(String keyword) {
    setState(() {
      _filteredData = _allData.where((item) {
        final cocokNama = item['nama']!
            .toLowerCase()
            .contains(keyword.toLowerCase());
        final cocokJurusan = _selectedJurusan == 'Semua' ||
            item['jurusan'] == _selectedJurusan;

        return cocokNama && cocokJurusan;
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Filter Search Mahasiswa',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // watermark nama & nim
          Container(
            width: double.infinity,
            color: Colors.blue.shade50,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
            child: const Text(
              'Nama: Muh. Habib Fahrezy  |  NIM: 60200124127',
              style: TextStyle(
                fontSize: 12,
                color: Colors.blue,
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // search bar
                TextField(
                  controller: _searchController,
                  onChanged: (value) => _filterData(value),
                  decoration: InputDecoration(
                    hintText: 'Cari nama mahasiswa...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              _filterData('');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),

                const SizedBox(height: 10),

                // dropdown filter jurusan
                Row(
                  children: [
                    const Text('Filter Jurusan: ',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedJurusan,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        items: _jurusanList.map((jurusan) {
                          return DropdownMenuItem(
                            value: jurusan,
                            child: Text(jurusan,
                                style: const TextStyle(fontSize: 14)),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedJurusan = value!;
                          });
                          // filter ulang dengan keyword yang ada
                          _filterData(_searchController.text);
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // info jumlah hasil
                Text(
                  'Menampilkan ${_filteredData.length} dari ${_allData.length} data',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),

          // list hasil filter
          Expanded(
            child: _filteredData.isEmpty
                ? const Center(
                    child: Text(
                      'Data tidak ditemukan 😕',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: _filteredData.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final item = _filteredData[index];
                      return Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.blue.shade100,
                            child: Text(
                              item['nama']![0], // inisial
                              style: const TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            item['nama']!,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${item['jurusan']}  •  Angkatan ${item['angkatan']}',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                          trailing: Chip(
                            label: Text(
                              item['angkatan']!,
                              style: const TextStyle(fontSize: 12),
                            ),
                            backgroundColor: Colors.blue.shade50,
                            padding: EdgeInsets.zero,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}