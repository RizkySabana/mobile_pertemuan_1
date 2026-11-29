
import 'dart:async';

// MODEL MATA KULIAH
class MataKuliah {
  final String kode;
  final String nama;
  final String hari;
  final int jamMulai;
  final int sks;
  final double? nilaiAkhir;

  MataKuliah({
    required this.kode,
    required this.nama,
    required this.hari,
    required this.jamMulai,
    required this.sks,
    this.nilaiAkhir,
  });
}

// MODEL TUGAS KULIAH (IMMUTABLE)
class TugasKuliah {
  final String id;
  final String judul;
  final String kodeMk;
  final int prioritas;
  final bool isSelesai;

  const TugasKuliah({
    required this.id,
    required this.judul,
    required this.kodeMk,
    required this.prioritas,
    required this.isSelesai,
  });

  TugasKuliah copyWith({
    String? id,
    String? judul,
    String? kodeMk,
    int? prioritas,
    bool? isSelesai,
  }) {
    return TugasKuliah(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      kodeMk: kodeMk ?? this.kodeMk,
      prioritas: prioritas ?? this.prioritas,
      isSelesai: isSelesai ?? this.isSelesai,
    );
  }
}

// SIMULASI FETCH DATA SERVER
Future<List<MataKuliah>> fetchKrsServer() async {
  await Future.delayed(const Duration(seconds: 1));

  return [
    MataKuliah(
      kode: 'IF101',
      nama: 'Pemrograman Dart',
      hari: 'Senin',
      jamMulai: 8,
      sks: 3,
      nilaiAkhir: 4.0,
    ),
    MataKuliah(
      kode: 'IF102',
      nama: 'Basis Data',
      hari: 'Senin',
      jamMulai: 8,
      sks: 3,
      nilaiAkhir: 3.5,
    ),
    MataKuliah(
      kode: 'IF103',
      nama: 'Jaringan Komputer',
      hari: 'Selasa',
      jamMulai: 10,
      sks: 2,
      nilaiAkhir: null,
    ),
  ];
}

Future<List<TugasKuliah>> fetchTugasServer({
  bool gagal = false,
}) async {
  await Future.delayed(const Duration(milliseconds: 1500));

  if (gagal) {
    throw Exception('Gagal mengambil data tugas dari server');
  }

  return [
    TugasKuliah(
      id: 'T001',
      judul: 'Tugas OOP Dart',
      kodeMk: 'IF101',
      prioritas: 1,
      isSelesai: false,
    ),
    TugasKuliah(
      id: 'T002',
      judul: 'Tugas Basis Data',
      kodeMk: 'IF102',
      prioritas: 2,
      isSelesai: false,
    ),
    TugasKuliah(
      id: 'T003',
      judul: 'Tugas Jaringan',
      kodeMk: 'IF103',
      prioritas: 3,
      isSelesai: true,
    ),
  ];
}

// CAMPUS ENGINE
class CampusEngine {
  List<MataKuliah> _krs = [];
  List<TugasKuliah> _tugas = [];

  List<MataKuliah> get krs => List.unmodifiable(_krs);
  List<TugasKuliah> get tugas => List.unmodifiable(_tugas);

  // Inisialisasi data secara paralel
  Future<void> inisialisasiData({
    bool gagalFetch = false,
  }) async {
    try {
      final hasil = await Future.wait<dynamic>([
        fetchKrsServer(),
        fetchTugasServer(gagal: gagalFetch),
      ]);

      _krs = hasil[0] as List<MataKuliah>;
      _tugas = hasil[1] as List<TugasKuliah>;

      print('Data KRS dan tugas berhasil dimuat.');
    } catch (e) {
      print('Terjadi kesalahan: $e');
    }
  }

  // Deteksi jadwal bentrok
  List<String> cekJadwalBentrok() {
    List<String> bentrok = [];

    for (int i = 0; i < _krs.length; i++) {
      for (int j = i + 1; j < _krs.length; j++) {
        if (_krs[i].hari == _krs[j].hari &&
            _krs[i].jamMulai == _krs[j].jamMulai) {
          bentrok.add(
            '${_krs[i].nama} bentrok dengan ${_krs[j].nama} '
            'pada ${_krs[i].hari} jam ${_krs[i].jamMulai}',
          );
        }
      }
    }

    return bentrok;
  }

  // Menghitung IPK rata-rata tertimbang
  double hitungIpk() {
    final matkulBerNilai = _krs
        .where((m) => m.nilaiAkhir != null)
        .toList();

    final totalNilai = matkulBerNilai.fold<double>(
      0,
      (total, m) => total + (m.sks * m.nilaiAkhir!),
    );

    final totalSks = matkulBerNilai.fold<int>(
      0,
      (total, m) => total + m.sks,
    );

    if (totalSks == 0) {
      return 0.0;
    }

    return totalNilai / totalSks;
  }

  // Menandai tugas selesai menggunakan copyWith
  void tandaiTugasSelesai(String id) {
    final index = _tugas.indexWhere((t) => t.id == id);

    if (index != -1) {
      _tugas[index] = _tugas[index].copyWith(
        isSelesai: true,
      );
    }
  }

  // Tugas belum selesai diurutkan berdasarkan prioritas
  List<TugasKuliah> tugasBelumSelesaiTerurut() {
    final hasil = _tugas
        .where((t) => t.isSelesai == false)
        .toList();

    hasil.sort(
      (a, b) => a.prioritas.compareTo(b.prioritas),
    );

    return hasil;
  }
}

// MAIN PROGRAM
Future<void> main() async {
  final campus = CampusEngine();

  await campus.inisialisasiData();

  print('\n=== JADWAL BENTROK ===');

  final bentrok = campus.cekJadwalBentrok();

  if (bentrok.isEmpty) {
    print('Tidak ada jadwal bentrok.');
  } else {
    for (final pesan in bentrok) {
      print(pesan);
    }
  }

  print('\n=== IPK ===');
  print(campus.hitungIpk());

  print('\n=== TUGAS BELUM SELESAI ===');

  for (final tugas in campus.tugasBelumSelesaiTerurut()) {
    print('${tugas.judul} - Prioritas ${tugas.prioritas}');
  }

  print('\n=== MENYELESAIKAN TUGAS T001 ===');

  campus.tandaiTugasSelesai('T001');

  for (final tugas in campus.tugas) {
    print('${tugas.judul} - Selesai: ${tugas.isSelesai}');
  }
}
