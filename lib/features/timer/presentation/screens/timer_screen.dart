import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app_timer/features/timer/application/timer_bloc.dart';
import 'package:app_timer/features/timer/data/repositories/timer_repository_impl.dart';
import 'package:app_timer/features/timer/domain/entities/ticker.dart';
import 'package:app_timer/features/timer/presentation/widgets/timer_view.dart';

/// The TimerScreen class is a StatelessWidget that provides a TimerBloc to its child TimerView.
class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimerBloc(timerRepository: TimerRepositoryImpl(Ticker())),
      child: BlocListener<TimerBloc, TimerState>(
        listener: (context, state) {
          if (state is TimerRunComplete) {
            _audioPlayer.play(AssetSource('Audio/Alarma.mp3'));
          }
          if (state is TimerInitial) {
            _audioPlayer.stop();
          }
        },
        child: const TimerView(),
      ),
    );
  }
}