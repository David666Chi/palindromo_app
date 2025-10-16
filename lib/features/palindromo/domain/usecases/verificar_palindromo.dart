class VerificarPalindromo {
  bool call(String texto) {
    final limpio = texto.toLowerCase().replaceAll(RegExp(r'[^a-záéíóúñ]'), '');
    return limpio == limpio.split('').reversed.join('');
  }
}