// extensions.dart

import '../data/Models_data.dart';

// Extension untuk Item
extension ItemDisplayExt<T> on Item<T> {
  String get displayInfo => "$name (${type.toUpperCase()})";
}

// Extension untuk list inventory
extension InventoryListExt<T> on List<Item<T>> {
  int get totalItems => length;

  Item<T>? findByName(String name) {
    try {
      return firstWhere(
        (item) => item.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }
}

// Extension untuk Player
extension PlayerStatExt on Player {
  void applyItem(Item item) {
    if (item.type == "potion") {
      hp += item.value as int;
    }

    if (item.type == "buff") {
      attack += attack * (item.value as double);
    }

    if (item.type == "weapon") {
      attack += 10;
    }
  }

  String get statInfo => "HP: $hp | Attack: ${attack.toStringAsFixed(1)}";
}
