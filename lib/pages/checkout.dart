import 'package:flower_app/provider/cart.dart' show Cart;
import 'package:flower_app/shared/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarGreen,
        title: const Text("checkout"),
        actions: [
          Row(
            children: [
              Consumer<Cart>(
                builder: ((context, cart, child) {
                  return Row(
                    children: [
                      Stack(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.add_shopping_cart),
                          ),
                        ],
                      ),

                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Text(
                          "\$ ${cart.price}",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ],
          ),
        ],
      ),
      body: Consumer<Cart>(
        builder: ((context, cart, child) {
          return Column(
            children: [
              SingleChildScrollView(
                child: SizedBox(
                  height: 660,
                  child: ListView.builder(
                    padding: EdgeInsets.all(8),
                    itemCount: cart.items.length,
                    itemBuilder: (BuildContext context, int index) {
                      final product = cart.items.keys.elementAt(index);
                      final quantity = cart.items[product]!;
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundImage: AssetImage(product.image),
                          ),
                          title: Text(product.name),
                          subtitle: Text(
                            "\$${product.price} - ${product.location}",
                          ),
                          trailing: SizedBox(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  onPressed: () => cart.delete(product),
                                  icon: Icon(Icons.remove),
                                ),
                                Text(
                                  "$quantity",
                                  style: TextStyle(fontSize: 16),
                                ),
                                IconButton(
                                  onPressed: () => cart.add(product),
                                  icon: Icon(Icons.add),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {},
                child: Text(
                  "Payment     \$${cart.price} ",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all<Color>(BTNgreen),
                  padding: WidgetStateProperty.all<EdgeInsets>(
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
