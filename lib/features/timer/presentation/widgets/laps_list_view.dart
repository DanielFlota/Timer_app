
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_timer/features/timer/application/timer_bloc.dart';

class LapsListView extends StatelessWidget {
  const LapsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerBloc, TimerState>(
      buildWhen: (previous, current) =>
          previous is! TimerRunInProgress ||
          current is! TimerRunInProgress ||
          previous.lapTimes.length != current.lapTimes.length,
      builder: (context, state) {
        if (state is TimerRunInProgress && state.lapTimes.isNotEmpty) {
          final lapTimes = state.lapTimes;
          return Expanded(
            child: ListView.builder(
              itemCount: lapTimes.length,
              itemBuilder: (context, index) {
                final lapTime = lapTimes[index];
                return ListTile(
                  title: Text('Lap ${index + 1}'),
                  trailing: Text('$lapTime s'),
                );
              },
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
