import 'package:flutter/material.dart';
import 'package:food_app/database.dart';
class Homepage extends StatelessWidget{
const Homepage({super.key});

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color.fromARGB(255, 82, 45, 25),
    appBar: AppBar(
      backgroundColor: const Color.fromARGB(255, 92, 71, 71),
      leading: Icon(Icons.arrow_back, color: Colors.white),
      title: Text(
        "Cuisines",
        style: TextStyle(color: Colors.white),
      ),
      actions: [
        Icon(Icons.more_vert, color: Colors.white)
      ],
    ),
    body: GridView.builder(
      itemCount: Database.itemList.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        return Container(
          color: const Color.fromARGB(255, 13, 14, 14),
          child: Column(
            children: [
              Container(
                height: 120,
                width: double.infinity,
                decoration:BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(
                        Database.itemList[index]["image"]!),
                      fit: BoxFit.cover)),
                ),
                SizedBox(height: 8,),
                Text(Database.itemList[index]["title"]!,
                  style:TextStyle(color: Colors.white)),
                Text(Database.itemList[index]["places"]!,
                  style:TextStyle(color: Colors.grey)), 
              ],
            ));
        }));
  }
}