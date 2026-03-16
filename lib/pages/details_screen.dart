// ignore_for_file: unused_import, dead_code, unused_label, must_be_immutable

import 'package:flower_app/pages/checkout.dart';
import 'package:flower_app/pages/item.dart';
import 'package:flower_app/provider/cart.dart';
import 'package:flower_app/shared/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Details extends StatefulWidget {
  Item product;
  Details({Key? key, required this.product}) : super(key: key);

  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
  //const Details({super.key});
  bool isReadMore = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appbarGreen,
        title: const Text("Details"),
        actions: [
          Row(
            children: [
              Consumer<Cart>(
                builder: ((context, cart, child) {
                  return Row(
                    children: [
                      Stack(
                        children: [
                          Container(
                            child: Text(
                              "${cart.totalItems}",
                              style: TextStyle(color: Colors.black),
                            ),

                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 99, 194, 127),
                              shape: BoxShape.circle,
                            ),
                          ),

                          IconButton(
                            onPressed: () {
                              Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Checkout(),
                            ),
                          );
                            },
                            icon: const Icon(Icons.add_shopping_cart),
                          ),
                        ],
                      ),

                      Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: Text("\$ ${cart.price}", style: TextStyle(fontSize: 16)),
                      ),
                    ],
                  );
                }),
              ),
            ],
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset(
                widget.product.image,
                cacheHeight: 900,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: 10),
                  Text(
                    widget.product.name,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 180),
                  Text(
                    "\$ ${widget.product.price}",
                    style: TextStyle(fontSize: 20),
                  ),
                  SizedBox(width: 10),
                ],
              ),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(196, 241, 39, 100),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text("new"),
                  ),
                  SizedBox(width: 8),
                  Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(right: 8),
                        child: Text("4.5", style: TextStyle(fontSize: 18)),
                      ),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star, color: Colors.amber),
                      Icon(Icons.star_half, color: Colors.amber),
                    ],
                  ),
                  SizedBox(width: 100),
                  Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.edit_location, size: 20),
                          SizedBox(width: 4),
                          Text(
                            widget.product.location,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 6),
                      Consumer<Cart>(
                        builder: ((context, cart, child) {
                          return Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  cart.delete(widget.product);
                                },
                                icon: Icon(Icons.remove),
                              ),
                              Text("${cart.getQuantity(widget.product)}", style: TextStyle(fontSize: 18)),
                              IconButton(
                                onPressed: () {
                                  cart.add(widget.product);
                                },
                                icon: Icon(Icons.add),
                              ),
                            ],
                          );
                        }),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(
                width: 390,
                child: Text(
                  "Details:",
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.start,
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                width: 390,
                child: Text(
                  "Flowers, also known as blossoms and blooms, are the reproductive structures of flowering plants. Typically, they are structured in four circular levels around the end of a stalk. These include: sepals, which are modified leaves that support the flower; petals, often designed to attract pollinators; male stamens, where pollen is presented; and female gynoecia, where pollen is received and its movement is facilitated to the egg. When flowers are arranged in a group, they are known collectively as an inflorescence.",
                  style: TextStyle(fontSize: 18),
                  maxLines: isReadMore ? 3 : null,
                  overflow: TextOverflow.fade,
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    isReadMore = !isReadMore;
                  });
                },
                child: Text(
                  isReadMore ? "Read more" : "Read less",
                  style: TextStyle(fontSize: 16),
                ),
              ),
              SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
