// Started with https://docs.flutter.dev/development/ui/widgets-intro
import 'package:flutter/material.dart';
import 'package:to_dont_list/app_theme.dart';
import 'package:to_dont_list/objects/food_item.dart';
import 'package:to_dont_list/objects/user_peofile.dart';
import 'package:to_dont_list/widgets/calorie_summary_card.dart';
import 'package:to_dont_list/widgets/food_list_item.dart';
import 'package:to_dont_list/widgets/food_dialog.dart';
import 'package:to_dont_list/widgets/profile_form.dart';

class CalorieTrackerApp extends StatefulWidget {
  const CalorieTrackerApp({super.key});

  @override
  State createState() => _CalorieTrackerAppState();
}

class _CalorieTrackerAppState extends State<CalorieTrackerApp> {
  UserProfile? _profile;
  final List<FoodItem> _foodItems = [];

  int get _totalCaloriesEaten {
    return _foodItems.fold(0, (sum, item) => sum + item.calories);
  }

  void _handleProfileCalculated(UserProfile profile) {
    setState(() {
      _profile = profile;
    });
  }

  void _handleFoodAdded(
      String name,
      int calories,
      TextEditingController nameController,
      TextEditingController caloriesController) {
    setState(() {
      _foodItems.insert(0, FoodItem(name: name, calories: calories));
      nameController.clear();
      caloriesController.clear();
    });
  }

  void _handleDeleteItem(FoodItem item) {
    setState(() {
      _foodItems.remove(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_profile == null) {
      return Scaffold(
        appBar: buildAppBar(context),
        body: ProfileForm(onProfileCalculated: _handleProfileCalculated),
      );
    }

    final maintenance = _profile!.maintenanceCalories();
    final eaten = _totalCaloriesEaten;

    return Scaffold(
        appBar: buildAppBar(context),
        body: Column(
          children: <Widget>[
            CalorieSummaryCard(maintenance: maintenance, eaten: eaten),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
              child: Row(
                children: <Widget>[
                  Text(
                    "Today's food",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  if (_foodItems.isNotEmpty)
                    Text(
                      'Long-press to remove',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                ],
              ),
            ),
            Expanded(
              child: _foodItems.isEmpty
                  ? const _EmptyFoodList()
                  : ListView(
                      // Bottom padding keeps the last card above the button.
                      padding: const EdgeInsets.only(top: 4, bottom: 96),
                      children: _foodItems.map((item) {
                        return FoodListItem(
                          item: item,
                          onDeleteItem: _handleDeleteItem,
                        );
                      }).toList(),
                    ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
            key: const Key("AddFoodButton"),
            icon: const Icon(Icons.add),
            label: const Text('Add food'),
            onPressed: () {
              showDialog(
                  context: context,
                  builder: (_) {
                    return FoodDialog(onFoodAdded: _handleFoodAdded);
                  });
            }));
  }
}

// Shown instead of a blank screen before any food has been logged.
class _EmptyFoodList extends StatelessWidget {
  const _EmptyFoodList();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(Icons.restaurant_menu, size: 56, color: scheme.outline),
          const SizedBox(height: 12),
          Text(
            'No food logged yet',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Tap "Add food" to start tracking.',
            style: TextStyle(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    title: 'Calorie Tracker',
    theme: appTheme,
    home: const CalorieTrackerApp(),
  ));
}