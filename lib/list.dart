import 'package:flutter/material.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final List<String> items = List<String>.generate(
    1000,
    (index) => 'item $index',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("ListView Page")),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  leading: const Icon(Icons.account_box, color: Colors.blue),
                  title: Text(
                    items[index],
                    style: const TextStyle(color: Color.fromARGB(255, 9, 9, 9)),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward,
                    color: Color.fromARGB(255, 6, 6, 6),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
