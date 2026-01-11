import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_practice/provider/search_provider.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer(
          builder: (context, ref, child) {
            final searchSate = ref.read(searchProvider.notifier);
            return TextField(
              decoration: InputDecoration(hint: Text('Search.....')),
              onChanged: (value) {
                searchSate.search(value);
              },
            );
          },
        ),
      ),
      body: Center(
        child: Consumer(
          builder: (context, ref, child) {
            return Text(
              ref.watch(searchProvider.select((value) => value.search)),
            );
          },
        ),
      ),
    );
  }
}
