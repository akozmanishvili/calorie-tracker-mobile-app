import 'package:flutter/material.dart';

typedef FoodAddedCallback = Function(
    String name,
    int calories,
    TextEditingController nameController,
    TextEditingController caloriesController);

class FoodDialog extends StatefulWidget {
  const FoodDialog({
    super.key,
    required this.onFoodAdded,
  });

  final FoodAddedCallback onFoodAdded;

  @override
  State<FoodDialog> createState() => _FoodDialogState();
}

class _FoodDialogState extends State<FoodDialog> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _caloriesController = TextEditingController();
  String _nameText = "";

  bool _isValid() {
    return _nameController.text.isNotEmpty &&
        int.tryParse(_caloriesController.text) != null;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    // Rounded outlined fields to match the profile screen.
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(12));

    return AlertDialog(
      icon: Icon(Icons.restaurant_menu, color: scheme.primary),
      title: const Text('Add food'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          TextField(
            key: const Key("FoodNameField"),
            onChanged: (value) {
              setState(() {
                _nameText = value;
              });
            },
            controller: _nameController,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: "Food",
              hintText: "What did you eat?",
              prefixIcon: const Icon(Icons.fastfood_outlined),
              border: border,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key("FoodCaloriesField"),
            onChanged: (value) {
              setState(() {});
            },
            controller: _caloriesController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: "Calories",
              hintText: "How many calories?",
              suffixText: "cal",
              prefixIcon: const Icon(Icons.local_fire_department_outlined),
              border: border,
            ),
          ),
        ],
      ),
      actions: <Widget>[
        // Theme colors replace the old hard-coded red/green buttons, which
        // had purple text that was hard to read.
        TextButton(
          key: const Key("CancelButton"),
          child: const Text('Cancel'),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        ElevatedButton(
          key: const Key("OKButton"),
          style: ElevatedButton.styleFrom(
            backgroundColor: scheme.primary,
            foregroundColor: scheme.onPrimary,
          ),
          onPressed: _isValid()
              ? () {
                  final calories = int.parse(_caloriesController.text);
                  widget.onFoodAdded(_nameText, calories, _nameController,
                      _caloriesController);
                  Navigator.pop(context);
                }
              : null,
          child: const Text('Add'),
        ),
      ],
    );
  }
}