// ignore_for_file: dead_code, unused_label, sort_child_properties_last, use_key_in_widget_constructors

import 'package:flower_app/pages/checkout.dart';
import 'package:flower_app/pages/details_screen.dart';
import 'package:flower_app/pages/item.dart';
import 'package:flower_app/pages/login.dart';
import 'package:flower_app/provider/cart.dart';
import 'package:flower_app/shared/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(237, 255, 255, 255),
      body: Padding(
        padding: const EdgeInsets.only(top: 20, left: 15, right: 15, bottom: 0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2 / 3,
            mainAxisSpacing: 5,
            crossAxisSpacing: 13,
          ),
          itemCount: items.length,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Details(product: items[index]),
                  ),
                );
              },
              child: GridTile(
                child: Stack(
                  children: [
                    Positioned(
                      right: 0,
                      left: 0,
                      top: -2,

                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(45),
                        child: Image.asset(
                          items[index].image,
                          fit: BoxFit.cover,
                          height: 260,
                          width: double.infinity,
                        ),
                      ),
                    ),
                  ],
                ),
                footer: GridTileBar(
                  trailing: Consumer<Cart>(
                    builder: (context, cart, child) {
                      return IconButton(
                        icon: const Icon(Icons.add, color: BTNgreen),
                        onPressed: () {
                          cart.add(items[index]);
                        },
                      );
                    },
                  ),
                  leading: Text(
                    "\$${items[index].price}",
                    style: TextStyle(color: Colors.black, fontSize: 14),
                  ),
                  title: Text(
                    items[index].name,
                    style: TextStyle(color: appbarGreen, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            );
          },
        ),
      ),

      drawer: Drawer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/OIP.webp"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  accountName: Text(
                    "Omar Dandis",
                    style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                  accountEmail: Text(
                    "omardandis8@gmail.com",
                    style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),
                  ),
                  currentAccountPictureSize: Size.square(85),
                  currentAccountPicture: CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage("assets/images/omar.jpeg"),
                  ),
                ),

                ListTile(
                  title: Text("Home"),
                  leading: Icon(Icons.home),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Home()),
                    );
                  },
                ),

                ListTile(
                  title: Text("My products"),
                  leading: Icon(Icons.add_shopping_cart),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Checkout()),
                    );
                  },
                ),

                ListTile(
                  title: Text("About"),
                  leading: Icon(Icons.help_center),
                  onTap: () {},
                ),

                ListTile(
                  title: Text("Logout"),
                  leading: Icon(Icons.exit_to_app),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  },
                ),
              ],
            ),

            Container(
              margin: EdgeInsets.only(bottom: 12),
              child: Text(
                "Developed by Omar Dandis © 2026",
                style: TextStyle(
                  fontSize: 16,
                  color: const Color.fromARGB(255, 158, 158, 158),
                ),
              ),
            ),
          ],
        ),
      ),

      appBar: AppBar(
        backgroundColor: appbarGreen,
        title: Consumer<Cart>(
          builder: (context, cart, child) {
            return Text("${cart.myName} ");
          },
        ),
        actions: [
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
                            MaterialPageRoute(builder: (context) => Checkout()),
                          );
                        },
                        icon: const Icon(Icons.add_shopping_cart, size: 20),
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
    );
  }
}
