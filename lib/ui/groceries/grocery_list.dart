import 'package:flutter/material.dart';
import 'package:grocery_flutter/models/grocery.dart';
import 'package:grocery_flutter/ui/groceries/grocery_form.dart';
import '../../data/mock_grocery_repository.dart';

class GroceryList extends StatefulWidget {
  const GroceryList({super.key});

  @override
  State<GroceryList> createState() => _GroceryListState();
}

class _GroceryListState extends State<GroceryList> {
  void onCreate(BuildContext context) async {
    final newGrocery = await Navigator.of(
      context,
    ).push<Grocery>(MaterialPageRoute(builder: (context) => const NewItem()));

    if (newGrocery != null) {
      setState(() {
        dummyGroceryItems.add(newGrocery);
      });
    }
  }

  void onDelete(Grocery grocery) {
    final index = dummyGroceryItems.indexOf(grocery);
    if (index == -1) return;

    final removeGrocery = dummyGroceryItems[index];

    setState(() {
      dummyGroceryItems.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Grocery Deleted"),
        action: SnackBarAction(
          label: "UNDO",
          onPressed: () {
            setState(() {
              dummyGroceryItems.insert(index, removeGrocery);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No items added yet.'));

    if (dummyGroceryItems.isNotEmpty) {
      content = ListView.builder(
        itemCount: dummyGroceryItems.length,
        itemBuilder: (context, index) {
          final grocery = dummyGroceryItems[index];
          return GroceryTile(grocery: grocery, onDismissed: () => onDelete(grocery));
        },
      );
    } else {
      content = Center(
        child: Text(
          "Empty list of grocery! Click + button to add your list of grocery.",
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groceries'),
        actions: [
          IconButton(
            onPressed: () => onCreate(context),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: content,
    );
  }
}

class GroceryTile extends StatelessWidget {
  const GroceryTile({super.key, required this.grocery, required this.onDismissed});

  final Grocery grocery;
  final VoidCallback onDismissed;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(grocery.id),
      direction: DismissDirection.horizontal,
      onDismissed: (direction) => onDismissed(),
      child: ListTile(
        leading: Container(
          width: 15,
          height: 15,
          color: grocery.category.color,
        ),
        title: Text(grocery.name),
        trailing: Text(grocery.quantity.toString()),
      ),
    );
  }
}
