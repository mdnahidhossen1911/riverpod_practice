import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_practice/provider/slider_provider.dart';

class SliderView extends ConsumerWidget {
  const SliderView({super.key});

  @override
  Widget build(BuildContext context, _) {
    return Scaffold(
      appBar: AppBar(title: Text('Slider'),backgroundColor: Colors.red,),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer(
              builder: (context, ref, child) {
                final slider = ref.watch(sliderProvider.select((state) => state.slider));
                return Container(
                  width: 200,
                  height: 200,
                  color: Colors.red.withOpacity(slider),
                );
              },
            ),
            Consumer(
              builder: (context, ref, child) {
                final number = ref.watch(sliderProvider.select((state) => state.slider));

                print(number);

                return Text(number.toString(), style: TextStyle(fontSize: 28));
              },
            ),
            Consumer(
              builder: (context, ref, child) {
                final isShow = ref.watch(sliderProvider.select((value) => value.isShow)); // for state lock

                print(isShow);

                return Text(isShow.toString(), style: TextStyle(fontSize: 28));
              },
            ),
            Consumer(
              builder: (context, ref, child) {
                return Slider(
                  value: ref.watch(sliderProvider).slider,
                  onChanged: (value) {
                    final sateProvider = ref.read(sliderProvider.notifier);

                    sateProvider.state = sateProvider.state.copyWith(
                      slider: value,
                    );
                  },
                );
              },
            ),

            Consumer(
              builder: (context, ref, child) {
                return Switch(
                  value: ref.watch(sliderProvider).isShow,
                  onChanged: (value) {
                    final isShowProvider = ref.read(sliderProvider.notifier);

                    isShowProvider.state = isShowProvider.state.copyWith(
                      isShow: value,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
