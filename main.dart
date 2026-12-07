import 'dart:async';
import 'dart:io';
import 'dart:vmservice_io';

import 'produksususteril.dart';
import 'produksusuuht.dart';

void main(List<String> args) {
  bool jalan = true;
  int nomor = 1;
  List katalog = [];
  while (jalan = true) {
    print('=============================');
    print('Supermarket Apa Adanya');
    print('=============================');
    print('1. Tambah Produk');
    print('2. Lihat Produk');
    print('3. Hapus Produk');
    print('4. Keluar');
    print('=============================');
    stdout.writeln('Pilih Menu (1/2/3/4) : ');
    String input = stdin.readLineSync()!;

    if (input == '1') {
      print('-- Tambah Produk --');
      print('=============================');
      print('1. Produk Susu Steril');
      print('2. Produk Susu UHT');
      print('=============================');
      stdout.writeln('Pilih Produk (1/2) : ');
      String inputtambah = stdin.readLineSync()!;

        if (inputtambah == '1') {
          stdout.writeln('Nama Produk Susu Steril : ');
          String namasteril = stdin.readLineSync()!;

          stdout.writeln('Harga Produk Susu Steril : ');
          double? hargasteril = double.tryParse(stdin.readLineSync()!);

          stdout.writeln('Kemasan Produk Susu Steril (1.Kaca/2.Kaleng) Jawab (1/2) : ');
          String kemasansteril = stdin.readLineSync()!;
          String kemasan2;
            if (kemasansteril == 1) {
              kemasan2 = 'Kaca';
            } else {
              kemasan2 = 'Kaleng';
            }

          stdout.writeln('Apakah Ada Diskon (ya/tidak) : ');
          String diskonsteril = stdin.readLineSync()!;
            if (diskonsteril == 'ya' || diskonsteril == 'YA' || diskonsteril == 'yA' || diskonsteril == 'Ya') {
              stdout.writeln('Berapa Persen Diskon ? (Tanpa %) : ');
              int persendiskon = int.parse(stdin.readLineSync()!);

              var produksteril = Produksususteril(
              id: nomor,
              nama: namasteril,
              harga: hargasteril,
              kemasan: kemasan2,
              );

              if (persendiskon > 0) {
              produksteril.sethargadiskon = produksteril.hargaDiskon(persendiskon, produksteril.getharga);
              }

              katalog.add(produksteril);
              nomor++;

              print('Produk Berhasil ditambahkan');
            } else {

              var produksteril = Produksususteril(
                id: nomor,
                nama: namasteril,
                harga: hargasteril,
                kemasan: kemasansteril,
              );

              katalog.add(produksteril);
              nomor++;
              print('Produk Berhasil ditambahkan');
            }

        } else if(inputtambah == '2') {
            stdout.writeln('Nama Produk Susu UHT : ');
            String namauht = stdin.readLineSync()!;

            stdout.writeln('Harga Produk Susu UHT : ');
            double? hargauht = double.tryParse(stdin.readLineSync()!);

            stdout.writeln('Rasa Produk Susu UHT : ');
            String rasauht = stdin.readLineSync()!;

            var prodsusuuht = Produksusuuht(
            id: nomor,
            nama: namauht,
            harga: hargauht,
            rasa: rasauht,
            );

            katalog.add(prodsusuuht);
            nomor++;
        }
    } else if (input == '2'){
      int urut = 1;
      if (katalog.length >= 1) {
        print('-- Lihat Produk --');
        print('=============================');
        for (var element in katalog) {
          if (element is Produksususteril) {
            print('${urut}. id = ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | ${element.gethargadiskon}');
          } else if (element is Produksusuuht) {
            print('${urut}. id = ${element.getid} | ${element.getnama} | ${element.getrasa} | ${element.getharga}');
          }
          urut++;
        }
      } else if (katalog.length <= 0) {
        print('Belum Ada Produk');
      }
    } else if (input == '3') {
      int urut = 1;
      if (katalog.length >= 1) {
        print('-- Lihat Produk --');
        print('=============================');
        for (var element in katalog) {
          if (element is Produksususteril) {
            print('${urut}. id = ${element.getid} | ${element.getnama} | ${element.getharga} | ${element.getkemasan} | ${element.gethargadiskon}');
          } else if (element is Produksusuuht) {
            print('${urut}. id = ${element.getid} | ${element.getnama} | ${element.getrasa} | ${element.getharga}');
          }
          urut++;
        }

        stdout.writeln('Produk Mana yang ingin dihapus Jawab (1/2/3/4..) : ');
        int hapus = int.parse(stdin.readLineSync()!);

        var posisi = -1;
        var produkterpilih;
        for (var i = 0; i < katalog.length; i++) {
          if (katalog[i].getid == hapus) {
            produkterpilih = katalog[i];
            posisi = i;
            break;
          }
        }

        stdout.write(
          'Apakah Anda yakin hapus produk ${produkterpilih.getnama}? (ya/tidak): ',
        );
        var verifinput = stdin.readLineSync()!;
        if (verifinput == 'ya') {
          katalog.removeAt(posisi);
          print('Produk berhasil dihapus');
        } else {
          print('Produk tidak jadi dihapus');
        }

      } else if (katalog.length <= 0) {
        print('Belum ada Katalog');
      }


        
    } else if (input == '4'){
      exit(0);
    }
  }
}