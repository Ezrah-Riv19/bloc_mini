import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/item_model.dart';

class ItemRepository {
  final Box<Item> _itemBox;
  final _uuid = const Uuid();

  ItemRepository({required Box<Item> itemBox}) : _itemBox = itemBox;

  Future<List<Item>> getItems() async {
    return _itemBox.values.toList();
  }

  Future<void> addItem(String title) async {
    final newItem = Item(
      id: _uuid.v4(),
      title: title,
      isCompleted: false,
    );
    await _itemBox.put(newItem.id, newItem);
  }

  Future<void> updateItem(Item item) async {
    await item.save();
  }

  Future<void> deleteItem(Item item) async {
    await item.delete();
  }
}
