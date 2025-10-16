import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../state/palindromo_cubit.dart';
import '../widgets/input_field.dart';
import '../widgets/result_display.dart';

class PalindromoPage extends StatefulWidget {
  const PalindromoPage({super.key});

  @override
  State<PalindromoPage> createState() => _PalindromoPageState();
}

class _PalindromoPageState extends State<PalindromoPage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PalindromoCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Verificador de Palíndromos'),
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: BlocBuilder<PalindromoCubit, PalindromoState>(
              builder: (context, state) {
                // Sync controller with state, useful if state is cleared
                if (state.texto.isEmpty && _controller.text.isNotEmpty) {
                  _controller.clear();
                }
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InputField(
                      controller: _controller,
                      onChanged: (text) =>
                          context.read<PalindromoCubit>().actualizarTexto(text),
                      onClear: () => context.read<PalindromoCubit>().clear(),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      // Disable button if text is empty to prevent error state
                      onPressed: state.texto.trim().isEmpty
                          ? null
                          : () {
                              // Hide keyboard for better UX
                              FocusScope.of(context).unfocus();
                              context.read<PalindromoCubit>().verificar();
                            },
                      child: const Text('Verificar'),
                    ),
                    const SizedBox(height: 48),
                    ResultDisplay(state: state),
                  ],
                ); 
              },
            ),
          ),
        ),
      ),
    );
  }
}
