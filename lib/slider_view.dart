import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_practice/provider/slider_provider.dart';

class SliderView extends ConsumerWidget {
  const SliderView({super.key});

  @override
  Widget build(BuildContext context, _) {

    print('main Builder');

    return Scaffold(
      appBar: AppBar(title: Text('Slider')),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer(builder: (context, ref, child) {
              final slider = ref.watch(sliderProvider);
              return Container(
                width: 200,
                height: 200,
                color: Colors.red.withOpacity(slider),
              );
            },),
            Consumer(
              builder: (context, ref, child) {
                final number = ref.watch(sliderProvider);

                print(number);

                return Text(number.toString(), style: TextStyle(fontSize: 28));
              },
            ),
            Consumer(
              builder: (context, ref, child) {
                return Slider(value: ref.watch(sliderProvider), onChanged: (value) {
                  ref.read(sliderProvider.notifier).state = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
