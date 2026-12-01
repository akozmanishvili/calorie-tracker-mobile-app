import 'package:flutter/material.dart';
import 'package:to_dont_list/objects/food_item.dart';

typedef FoodRemovedCallback = Function(FoodItem item);

// One logged food, shown as a card: initial in a circle, the full food name
// (wraps instead of being cut off), and the calories in a pill on the right.
class FoodListItem extends StatelessWidget {
  FoodListItem({
    required this.item,
    required this.onDeleteItem,
  }) : super(key: ObjectKey(item));

  final FoodItem item;
  final FoodRemovedCallback onDeleteItem;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      color: scheme.surfaceContainerLow,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      // Keeps the long-press ripple inside the rounded corners.
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onLongPress: () {
          onDeleteItem(item);
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: CircleAvatar(
          // foregroundColor fixes the old purple-on-purple initial.
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          child: Text(item.abbrev().toUpperCase()),
        ),
        // No maxLines, so long names wrap onto a second line.
        title: Text(
          item.name,
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: scheme.secondaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '${item.calories} cal',
            style: textTheme.labelLarge
                ?.copyWith(color: scheme.onSecondaryContainer),
          ),
        ),
      ),
    );
  }
}