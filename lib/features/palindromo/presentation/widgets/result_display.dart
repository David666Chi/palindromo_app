import 'package:flutter/material.dart';
import '../state/palindromo_cubit.dart';

class ResultDisplay extends StatelessWidget {
  final PalindromoState state;

  const ResultDisplay({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Determine the text style based on the status
    TextStyle? style;
    switch (state.status) {
      case PalindromoStatus.success:
        style = theme.textTheme.displayMedium?.copyWith(color: colorScheme.primary);
        break;
      case PalindromoStatus.failure:
        style = theme.textTheme.displayMedium?.copyWith(color: colorScheme.error);
        break;
      case PalindromoStatus.error:
        style = theme.textTheme.bodyLarge?.copyWith(color: colorScheme.error);
        break;
      case PalindromoStatus.initial:
      default:
        style = theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurface.withOpacity(0.6));
        break;
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(scale: animation, child: child),
        );
      },
      child: Text(
        // Use a unique key to tell the AnimatedSwitcher that the widget has changed
        state.message,
        key: ValueKey<String>(state.message + state.status.toString()),
        style: style,
        textAlign: TextAlign.center,
      ),
    );
  }
}
