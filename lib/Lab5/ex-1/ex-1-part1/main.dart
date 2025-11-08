import 'package:flutter/material.dart';

void main() {
  runApp( MaterialApp(
    home: Scaffold(
      body: Padding(padding: EdgeInsets.all(40),
        child: Column(
          children: [
            Container(
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Row(
                    children: [
                      Padding(padding: EdgeInsets.only(left: 30)),
                      Icon(Icons.travel_explore, color: Colors.white,),
                      Padding(padding: EdgeInsets.only(right: 20)),
                      Text("Traveling",
                      style: TextStyle(fontSize: 20, color: Colors.white))
                      
                    ],
                  ),
                ),
            ),
            Container(
                padding: EdgeInsets.all(20),
                margin: EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Center(
                  child: Row(
                    children: [
                      Padding(padding: EdgeInsets.only(left: 30)),
                      Icon(Icons.skateboarding, color: Colors.white,),
                      Padding(padding: EdgeInsets.only(right: 20)),
                      Text("Skating",
                      style: TextStyle(fontSize: 20, color: Colors.white))
                      
                    ],
                  ),
                ),
            ),
          ],
        ),
      ),
    ),
      
  ));
}

