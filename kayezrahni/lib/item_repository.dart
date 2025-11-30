import 'package:hive/hive.dart';
import 'package:kayezrahni/models/item_model.dart';
import 'package:uuid/uuid.dart';

class ItemRepository {
  final Box<Item> _itemBox;
  final Uuid _uuid;

  ItemRepository({required Box<Item> itemBox})
    : _itemBox = itemBox,
      _uuid = const Uuid();

  Future<List<Item>> getItems() async {
    return _itemBox.values.toList();
  }

  Future<void> addItem(String title) async {
    final newItem = Item(id: _uuid.v4(), title: title);
    await _itemBox.put(newItem.id, newItem);
  }

  Future<void> updateItem(Item item) async {
    await item.save();
  }

  Future<void> deleteItem(Item item) async {
    await item.delete();
  }
}
