class KeranjangKosongException implements Exception {
  final String message;

  KeranjangKosongException(this.message);

  @override
  String toString() => message;
}

class StokTidakCukupException implements Exception {
  final String message;

  StokTidakCukupException(this.message);

  @override
  String toString() => message;
}