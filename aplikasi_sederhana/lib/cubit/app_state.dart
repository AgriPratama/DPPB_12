class AppState {
  final int counter;

  const AppState({this.counter = 0});

  AppState copyWith({int? counter}) {
    return AppState(counter: counter ?? this.counter);
  }
}
