import 'package:flutter_riverpod/legacy.dart';

final sliderProvider = StateProvider<AppState>((ref) {
  return AppState(slider: 0.0, isShow: false);
});

class AppState {
  final double slider;
  final bool isShow;

  AppState({required this.slider, required this.isShow});

  AppState copyWith({double? slider, bool? isShow}) {
    return AppState(
      slider: slider ?? this.slider,
      isShow: isShow ?? this.isShow,
    );
  }
}
