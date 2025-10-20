import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_timer/features/timer/application/timer_bloc.dart';
import 'package:app_timer/features/timer/presentation/widgets/timer_text.dart';

class TimerProgressIndicator extends StatelessWidget {
  const TimerProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerBloc, TimerState>(
      builder: (context, state) {
        final double progress = state.duration / state.initialDuration;
        return Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 10,
                backgroundColor: Colors.grey.shade300,
              ),
            ),
            const TimerText(),
          ],
        );
      },
    );
  }
}
