import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum PalindromoStatus { initial, loading, success, failure, error }

class PalindromoState extends Equatable {
  final String texto;
  final bool esPalindromo;
  final PalindromoStatus status;
  final String message;

  const PalindromoState({
    this.texto = '',
    this.esPalindromo = false,
    this.status = PalindromoStatus.initial,
    this.message = 'Escribe una palabra o frase para comenzar.',
  });

  PalindromoState copyWith({
    String? texto,
    bool? esPalindromo,
    PalindromoStatus? status,
    String? message,
  }) {
    return PalindromoState(
      texto: texto ?? this.texto,
      esPalindromo: esPalindromo ?? this.esPalindromo,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [texto, esPalindromo, status, message];
}

class PalindromoCubit extends Cubit<PalindromoState> {
  PalindromoCubit() : super(const PalindromoState());

  void actualizarTexto(String nuevoTexto) {
    // When user types, reset to initial to hide previous result
    if (state.status != PalindromoStatus.initial) {
      emit(state.copyWith(texto: nuevoTexto, status: PalindromoStatus.initial, message: ''));
    } else {
      emit(state.copyWith(texto: nuevoTexto));
    }
  }

  void verificar() {
    final textoOriginal = state.texto;
    if (textoOriginal.trim().isEmpty) {
      emit(state.copyWith(
        status: PalindromoStatus.error,
        message: 'El campo no puede estar vacío.',
      ));
      return;
    }

    final limpio = _limpiarTexto(textoOriginal);

    if (limpio.isEmpty) {
      emit(state.copyWith(
        status: PalindromoStatus.error,
        message: 'La entrada no contiene caracteres válidos.',
      ));
      return;
    }

    final resultado = limpio == limpio.split('').reversed.join('');
    final status = resultado ? PalindromoStatus.success : PalindromoStatus.failure;
    final message = resultado ? '¡Es un palíndromo! ✅' : 'No es un palíndromo ❌';

    emit(state.copyWith(
      esPalindromo: resultado,
      status: status,
      message: message,
    ));
  }

  String _limpiarTexto(String texto) {
    const conAcentos = 'áéíóúü';
    const sinAcentos = 'aeiouu';
    var textoLimpio = texto.toLowerCase();

    for (int i = 0; i < conAcentos.length; i++) {
      textoLimpio = textoLimpio.replaceAll(conAcentos[i], sinAcentos[i]);
    }

    // Keep ñ and alphanumeric characters
    return textoLimpio.replaceAll(RegExp(r'[^a-z0-9ñ]'), '');
  }

  void clear() {
    emit(const PalindromoState());
  }
}
