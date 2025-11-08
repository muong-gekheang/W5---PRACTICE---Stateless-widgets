import 'package:flutter/material.dart';

enum Product {
  dart(
    title: 'Dart',
    description: 'The best object-oriented language',
    image: 'assets/ex3/dart.png',
  ),
  flutter(
    title: 'Flutter',
    description: 'the best mobile widet library',
    image: 'assets/ex3/flutter.png',
  ),
  firebase(
    title: 'Firebase',
    description: 'The best cloud database',
    image: 'assets/ex3/firebase.png',
  );

  // Fields
  final String title;
  final String description;
  final String image;

  // Constructor
  const Product({
    required this.title,
    required this.description,
    required this.image,
  });
}

void main(){
  runApp(MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: EdgeInsets.all(5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Products", style: TextStyle(fontSize: 25),),
            Container(
              color: Colors.blue,
              child: Padding(padding: EdgeInsets.all(15),
                child: Column(
                  children: [
                    ProductCard(product: Product.dart),
                    ProductCard(product: Product.flutter),
                    ProductCard(product: Product.firebase)
                  ]
                  ),
              ),
            )
          ],
        ),
      ),
    ),         
    ),
  );
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: SizedBox(width: double.infinity,
        child: Padding(padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: 
            [
              SizedBox(
                width: 80,
                height: 80,
                child: Image.asset(product.image, fit: BoxFit.cover,)
              ),
              SizedBox(height: 10,),
              Text(product.title, style: TextStyle(fontSize: 35),),
              SizedBox(height: 10,),
              Text(product.description, style: TextStyle(fontSize: 15),),
              SizedBox(height: 10,),
            ],
          ),
        ),
      ),
    );
  }

}