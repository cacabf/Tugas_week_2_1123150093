import 'dart:io';


double tambah(double a, double b) => a + b;
double kurang(double a, double b) => a - b;
double kali(double a, double b) => a * b;
double bagi(double a, double b) {
  if (b == 0) {
    throw Exception('Error: Tidak bisa membagi dengan nol!');
  }
  return a / b;
}

// Fungsi input angka dengan validasi
double _readNumber(String label) {
  while (true) {
    stdout.write('$label: ');
    final input = stdin.readLineSync();
    if (input == null) continue;
    final value = double.tryParse(input.trim());
    if (value != null) return value;
    print('Input tidak valid. Masukkan angka.');
  }
}

void main() {
  while (true) {
    print('\n=== Kalkulator Sederhana ===');
    print('1) Tambah');
    print('2) Kurang');
    print('3) Kali');
    print('4) Bagi');
    print('5) Keluar');
    stdout.write('Pilih (1-5): ');
    final pilih = stdin.readLineSync()?.trim();

    if (pilih == '5') {
      print('Bye!');
      return;
    }

    final a = _readNumber('Masukkan angka pertama');
    final b = _readNumber('Masukkan angka kedua');

    switch (pilih) {
      case '1':
        print('Hasil: ${tambah(a, b)}');
        break;
      case '2':
        print('Hasil: ${kurang(a, b)}');
        break;
      case '3':
        print('Hasil: ${kali(a, b)}');
        break;
      case '4':
        try {
          print('Hasil: ${bagi(a, b)}');
        } catch (e) {
          print(e);
        }
        break;
      default:
        print('Pilihan tidak dikenal.');
    }
  }
}
