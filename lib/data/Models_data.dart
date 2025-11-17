// models.dart

class Item<T> {
  final String name;
  final T value;
  final String type;

  Item({required this.name, required this.value, required this.type});
}

class Player {
  String name;
  int hp;
  double attack;

  Player({required this.name, required this.hp, required this.attack});
}

class Inventory<T> {
  final List<Item<T>> items = [];

  void addItem(Item<T> item) {
    items.add(item);
  }

  void removeItem(Item<T> item) {
    items.remove(item);
  }
}
