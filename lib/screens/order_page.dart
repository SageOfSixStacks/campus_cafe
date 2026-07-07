import "package:campus_cafe/widgets/menu_item_tile.dart";
import "package:flutter/material.dart";

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => OrderPageState();
}

class OrderPageState extends State<OrderPage> {
  List<MenuItem> menuItems = [
    MenuItem("Banku and Okro", 3.00, 0),
    MenuItem("Rice and Stew", 7.00, 0),
    MenuItem("Jollof Rice and Chicken", 36.00, 0),
    MenuItem("Fufu and Abenkwan", 3.00, 0),
    MenuItem("Yam and Kontomire", 8.00, 0),
  ];

  void addQuantity(int i) {
    setState(() {
      menuItems[i].quantity += 1;
    });
  }

  void subQuantity(i) {
    if (menuItems[i].quantity - 1 >= 0) {
      setState(() {
        menuItems[i].quantity -= 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CampusCafe- New Order"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 15),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: menuItems.length,
                itemBuilder: (context, i) => MenuItemTile(
                  name: menuItems[i].name,
                  price: menuItems[i].price,
                  quantity: menuItems[i].quantity,
                  onAdd: () {
                    addQuantity(i);
                  },
                  onSub: () {
                    subQuantity(i);
                  },
                ),
              ),
            ),
            Container(
              height: 100,
              decoration: BoxDecoration(color: Colors.teal[100]),
              padding: EdgeInsets.only(left: 15, right: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "GHS ${menuItems.fold(0.0, (value, m) => value + (m.quantity * m.price))}",
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuItem {
  final String name;
  final double price;
  int quantity;
  MenuItem(this.name, this.price, this.quantity);
}
