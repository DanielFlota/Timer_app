import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_timer/features/timer/application/timer_bloc.dart';

/// The TimerText class is a StatelessWidget in Dart that displays a timer in minutes and seconds
/// format. It allows setting a custom duration on tap when the timer is in its initial state.
class TimerText extends StatelessWidget {
  const TimerText({super.key});

  @override
  Widget build(BuildContext context) {
    final duration = context.select((TimerBloc bloc) => bloc.state.duration);
    final minutesStr =
        ((duration / 60) % 60).floor().toString().padLeft(2, '0');
    final secondsStr = (duration % 60).floor().toString().padLeft(2, '0');

    return BlocBuilder<TimerBloc, TimerState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: state is TimerInitial
              ? () => _showSetDurationDialog(context)
              : null,
          child: Text(
            '$minutesStr:$secondsStr',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
        );
      },
    );
  }
}

void _showSetDurationDialog(BuildContext context) {
  final TextEditingController controller = TextEditingController();
  final formKey = GlobalKey<FormState>();

  showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Set Custom Duration'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Duration in seconds',
              hintText: 'e.g., 120',
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a duration';
              }
              final int? newDuration = int.tryParse(value);
              if (newDuration == null || newDuration <= 0) {
                return 'Please enter a positive number';
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                final newDuration = int.parse(controller.text);
                context
                    .read<TimerBloc>()
                    .add(TimerStarted(duration: newDuration));
                Navigator.of(dialogContext).pop();
              }
            },
            child: const Text('Start'),
          ),
        ],
      );
    },
  );
}
