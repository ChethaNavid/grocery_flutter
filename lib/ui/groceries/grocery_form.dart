import 'package:flutter/material.dart';
import '../../models/grocery.dart';

class NewItem extends StatefulWidget {
  const NewItem({super.key, this.grocery, required this.isEdited});

  final Grocery? grocery;
  final bool isEdited;

  @override
  State<NewItem> createState() {
    return _NewItemState();
  }
}

class _NewItemState extends State<NewItem> {
  // Default settings
  static const defaultName = "New grocery";
  static const defaultQuantity = 1;
  static const defaultCategory = GroceryCategory.fruit;

  // Inputs
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  GroceryCategory _selectedCategory = defaultCategory;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    // Initialize intputs with default settings
    if (widget.isEdited) {
      _nameController.text = widget.grocery!.name;
      _quantityController.text = widget.grocery!.quantity.toString();
      _selectedCategory = widget.grocery!.category;
    } else {
      _nameController.text = defaultName;
      _quantityController.text = defaultQuantity.toString();
    }
  }

  @override
  void dispose() {
    super.dispose();

    // Dispose the controlers
    _nameController.dispose();
    _quantityController.dispose();
  }

  void onReset() {
    // Will be implemented later - Reset all fields to the initial values
    setState(() {
      _nameController.text = defaultName;
      _quantityController.text = defaultQuantity.toString();
      _selectedCategory = defaultCategory;
    });
  }

  void onAdd() {
    // Will be implemented later - Create and return the new grocery
    if (!_formKey.currentState!.validate()) return;

    final groceryName = _nameController.text;
    final quantity = int.parse(_quantityController.text);

    final newGrocery = Grocery(
      name: groceryName,
      quantity: quantity,
      category: _selectedCategory,
    );

    Navigator.of(context).pop(newGrocery);
  }

  void onEdit() {
    // Will be implemented later - Create and return the new grocery
    if (!_formKey.currentState!.validate()) return;

    final groceryName = _nameController.text;
    final quantity = int.parse(_quantityController.text);

    final newGrocery = Grocery(
      name: groceryName,
      quantity: quantity,
      category: _selectedCategory,
    );

    Navigator.of(context).pop(newGrocery);
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter a name";
    }
    return null;
  }

  String? validateQuantity(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter a quantity";
    }
    final qty = int.tryParse(value);
    if (qty == null || qty <= 0) {
      return 'Quantity must be a positive number';
    }
    return null;
  }

  String? validateCategory(GroceryCategory? value) {
    if (value != null && Grocery.notEdibleCategories.contains(value)) {
      return 'Please select an edible category';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: widget.isEdited ? Text('Edit item') : Text('Add a new item'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                maxLength: 50,
                decoration: const InputDecoration(label: Text('Name')),
                validator: (value) => validateName(value),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _quantityController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        label: Text('Quantity'),
                      ),
                      validator: (value) => validateQuantity(value),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<GroceryCategory>(
                      initialValue: _selectedCategory,
                      items: GroceryCategory.values.map((category) {
                        return DropdownMenuItem<GroceryCategory>(
                          value: category,
                          child: Row(
                            children: [
                              Container(
                                width: 15,
                                height: 15,
                                color: category.color,
                              ),
                              const SizedBox(width: 10),
                              Text(category.label),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _selectedCategory = value;
                          });
                        }
                      },
                      validator: (value) => validateCategory(value),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(onPressed: onReset, child: const Text('Reset')),
                  ElevatedButton(
                    onPressed: widget.isEdited ? onEdit : onAdd,
                    child: widget.isEdited
                        ? Text('Edit Item')
                        : Text('Add Item'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
