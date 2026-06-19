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
              padding: const EdgeInsetsGeometry.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              child: ListTile(
              leading: Icon(Icons.account_box, color: Colors.amber),
              title: Text(
                items[index],
                style: TextStyle(color: const Color.fromARGB(255, 67, 97, 66)),
              ),
              trailing: Icon(
                Icons.arrow_forward,
                color: const Color.fromARGB(255, 6, 6, 6),
              ),
            );
          },
        ),
      ),
    );
  }
}
