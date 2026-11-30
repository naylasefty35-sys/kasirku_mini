import 'models/models.dart';
import 'models/exceptions.dart';

void main() {
  final produk = ProdukMakanan.restok('MKN001', 'Nasi Goreng', 15000, 2);
  final keranjang = Keranjang()..tambah(produk, jumlah: 5); // sengaja melebihi stok

  try {
    final transaksi = keranjang.checkout();
    print('Checkout berhasil: ${transaksi.idTransaksi}');
  } on StokTidakCukupException catch (e) {
    print('Gagal: ${e.message}');
  } on KeranjangKosongException catch (e) {
    print('Gagal: ${e.message}');
  } finally {
    print('Proses checkout selesai diproses.'); // selalu jalan, berhasil atau gagal
  }
}