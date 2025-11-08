import 'package:flutter/material.dart';

void main(){
    runApp(MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Products", style: TextStyle(fontSize: 25),),
            Card(
              color: Colors.white,
              child: SizedBox(width: double.infinity,
                child: Padding(padding: EdgeInsetsGeometry.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: 
                    [
                      SizedBox(
                        width: 80,
                        height: 80,
                        child: Image.asset('assets/ex3/dart.png', fit: BoxFit.cover,)
                      ),
                      SizedBox(height: 10,),
                      Text('Dart', style: TextStyle(fontSize: 35),),
                      SizedBox(height: 10,),
                      Text('The best object language', style: TextStyle(fontSize: 15),),
                      SizedBox(height: 10,),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),         
    ),
  );        
}
