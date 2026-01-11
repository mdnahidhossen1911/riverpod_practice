import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

/// stateful

final number = StateProvider<int>((ref) {
  return 0;
});

class CounterView extends ConsumerStatefulWidget {
  const CounterView({super.key});

  @override
  ConsumerState<CounterView> createState() => _MyHomePageState();
}

class _MyHomePageState extends ConsumerState<CounterView> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Consumer(
              builder: (context, ref, child) {
                return Text(
                  ref.watch(number).toString(),
                  style: TextStyle(fontSize: 48, fontWeight: FontWeight.w600),
                );
              },
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () {
                  ref.read(number.notifier).state++;
                }, child: Text('+')),
                ElevatedButton(onPressed: () {
                  ref.read(number.notifier).state--;
                }, child: Text('-')),
              ],
            )
          ],
        ),
      ),
    );
  }
}

/// stateless

// final name = Provider<String>((ref) {
//   return 'MD Nahid Hossen';
// });

// class MyHomePage extends ConsumerWidget {
//   const MyHomePage({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//
//     final names = ref.watch(name);
//
//     return Scaffold(
//       body: Center(
//         child: Column(
//           children: [
//             Text(names,style: TextStyle(fontSize: 48,fontWeight: FontWeight.w600),)
//           ],
//         ),
//       ),
//     );
//   }
// }
