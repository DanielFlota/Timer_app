part of 'timer_bloc.dart';

/// The `sealed class TimerState extends Equatable` in Dart is defining a base class `TimerState` that
/// is marked as `sealed`. In Dart, a sealed class restricts its subclasses to be defined in the same
/// file. This helps in ensuring that all possible subclasses of `TimerState` are known and handled
/// within the same file.
sealed class TimerState extends Equatable {
  const TimerState(this.duration, this.initialDuration);
  final int duration;
  final int initialDuration;

  @override
  List<Object> get props => [duration, initialDuration];
}

/// The `TimerInitial` class represents the initial state of a timer with a specified duration in Dart.
class TimerInitial extends TimerState {
  const TimerInitial(int duration) : super(duration, duration);

  @override
  String toString() => 'TimerInitial { duration: $duration }';
}

/// The `TimerRunInProgress` class represents the state of a timer that is currently ticking with a specific
/// duration.
class TimerRunInProgress extends TimerState {
  const TimerRunInProgress(
    int duration,
    int initialDuration, {
    this.lapTimes = const [],
  }) : super(duration, initialDuration);

  final List<int> lapTimes;

  TimerRunInProgress copyWith({
    int? duration,
    List<int>? lapTimes,
  }) {
    return TimerRunInProgress(
      duration ?? this.duration,
      initialDuration,
      lapTimes: lapTimes ?? this.lapTimes,
    );
  }

  @override
  List<Object> get props => [duration, initialDuration, lapTimes];

  @override
  String toString() =>
      'TimerRunInProgress { duration: $duration, laps: ${lapTimes.length} }';
}

/// The `TimerFinished` class represents a state where the timer has finished.
class TimerRunComplete extends TimerState {
  const TimerRunComplete(int initialDuration) : super(0, initialDuration);
}