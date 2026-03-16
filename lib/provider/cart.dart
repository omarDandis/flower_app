


import 'package:flower_app/pages/item.dart';
import 'package:flutter/material.dart';

class Cart with ChangeNotifier {
  String myName = "flower user";
  Map<Item, int> items = {}; 
  double price = 0.0;

   add(Item product) {
    if (items.containsKey(product)) {
      items[product] = items[product]! + 1;
    } else {
      items[product] = 1;
    }

    price = double.parse(
      (price + product.price).toStringAsFixed(2),
    );

    notifyListeners();
  }

   delete(Item product) {
    if (!items.containsKey(product)) return;

    if (items[product]! > 1) {
      items[product] = items[product]! - 1;
    } else {
      items.remove(product);
    }

    price = double.parse(
      (price - product.price).toStringAsFixed(2),
    );

    notifyListeners();
  }

  int getQuantity(Item product) {
    return items[product] ?? 0;
  }

int get totalItems {
  int total = 0;
  items.forEach((key, value) {
    total += value;
  });
  return total;
}



  List<Item> get products => items.keys.toList();


  /*String myName = "flower user";

  List selectedProduct = [

  ];
  double price = 0.0;

  add(Item product) {
    selectedProduct.add(product);
    price = double.parse(
    (price + product.price).toStringAsFixed(2),
  );
    notifyListeners();
  }

  delete(Item product) {
    selectedProduct.remove(product);
    price = double.parse(
    (price - product.price).toStringAsFixed(2),
  );
    notifyListeners();
  }*/

}