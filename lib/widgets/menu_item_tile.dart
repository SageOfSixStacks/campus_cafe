import 'package:flutter/material.dart';

class MenuItemTile extends StatelessWidget {
  final String name;
  final double price;
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onSub;

  const MenuItemTile({
    super.key,
    required this.name,
    required this.price,
    required this.quantity,
    required this.onAdd,
    required this.onSub,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 15, left: 15, right: 15),

      child: Container(
        decoration: BoxDecoration(
          // border: Border.all(),
          borderRadius: BorderRadius.circular(5),
          color: Colors.grey[350],
        ),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(child: Text(name, style: TextStyle(fontSize: 18))),
                  SizedBox(height: 8),
                  SizedBox(
                    child: Text("GHS $price", style: TextStyle(fontSize: 14)),
                  ),
                ],
              ),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      onSub();
                    },
                    child: Container(
                      height: 25,
                      width: 25,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Center(
                        child: Icon(Icons.remove, size: 16, color: Colors.teal),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 8, right: 8),
                    child: Text("$quantity"),
                  ),
                  InkWell(
                    onTap: () {
                      onAdd();
                    },
                    child: Container(
                      height: 25,
                      width: 25,
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Center(
                        child: Icon(Icons.add, color: Colors.white, size: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
