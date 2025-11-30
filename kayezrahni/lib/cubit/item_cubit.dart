import 'package:flutter_bloc/flutter_bloc.dart';
import '../repository/item_repository.dart';
import '../item_state.dart';
import '../models/item_model.dart';

class ItemCubit extends Cubit<ItemState> {
  final ItemRepository _repository;

  ItemCubit(this._repository) : super(ItemInitial());

  Future<void> loadItems() async {
    emit(ItemLoading());
    final items = await _repository.getItems();
    emit(ItemLoaded(items));
  }

  Future<void> addItem(String title) async {
    await _repository.addItem(title);
    loadItems();
  }

  Future<void> updateItem(Item item, {bool? isCompleted}) async {
    final updatedItem = item.copyWith(
      isCompleted: isCompleted ?? item.isCompleted,
    );
    await _repository.updateItem(updatedItem);

    if (state is ItemLoaded) {
      final currentItems = (state as ItemLoaded).items;
      final itemIndex = currentItems.indexWhere((i) => i.id == item.id);
      if (itemIndex != -1) {
        currentItems[itemIndex] = updatedItem;
        emit(ItemLoaded(List.from(currentItems)));
      }
    }
  }

  Future<void> deleteItem(Item item) async {
    await _repository.deleteItem(item);
    loadItems();
  }
}
