import 'package:flutter/material.dart';

void main() {
  runApp( MaterialApp(
    home: Scaffold(
      body: Padding(padding: EdgeInsets.all(40),
        child: Column(
          children: [
            HobbyCard(title: "Traveling", iconData: Icons.travel_explore, color: Colors.green),
            HobbyCard(title: "Skating", iconData: Icons.skateboarding, color: Colors.blueGrey,)
          ],
        ),
      ),
    ),
      
  ));
}

class HobbyCard extends StatelessWidget{
  final String title;
  final IconData iconData;
  final Color? color;
  const HobbyCard({super.key, required  this.title, required this.iconData, this.color});
  @override
  Widget build(BuildContext context) {
    return 
      Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: color ?? Colors.blue,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Row(
            children: [
              Padding(padding: EdgeInsets.only(left: 30)),
              Icon(iconData, color: Colors.white,),
              Padding(padding: EdgeInsets.only(right: 20)),
              Text(title,
              style: TextStyle(fontSize: 20, color: Colors.white))
              
            ],
          ),
        ),
    );
  }

}

