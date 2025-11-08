import 'package:flutter/material.dart';

void main(){
  runApp(MaterialApp(
    home: Scaffold(
      body: Column(
        children: [
          Container(
            height: 40,
            color: Colors.blue.shade300,
          ),
          SizedBox(height: 15,),
           Expanded(
            child: ListView(
              padding: EdgeInsets.all(10),
              children: [
                CityWeatherCard(
                  gradient: LinearGradient(
                      colors: [Color(0xFFF4C4F3), Color(0xFFFC67FA)]),
                  cityName: "Phnom Penh",
                  minTemp: 10,
                  maxTemp: 30,
                  currentTemp: 12.2,
                  imagePath: 'assets/ex4/cloudy.png',
                ),
                SizedBox(height: 15),
                CityWeatherCard(
                  gradient: LinearGradient(
                      colors: [Color(0xFFDCE35B), Color(0xFF45B649)]),
                  cityName: "Paris",
                  minTemp: 10,
                  maxTemp: 40,
                  currentTemp: 22.2,
                  imagePath: 'assets/ex4/sunny.png',
                ),
                SizedBox(height: 15),
                CityWeatherCard(
                  gradient: LinearGradient(
                      colors: [Color(0xFF7F7FD5), Color(0xFF86a8e7)]),
                  cityName: "Rome",
                  minTemp: 10,
                  maxTemp: 40,
                  currentTemp: 45.2,
                  imagePath: 'assets/ex4/sunnyCloudy.png',
                ),
                SizedBox(height: 15),
                CityWeatherCard(
                  gradient: LinearGradient(
                      colors: [Color(0xFF355C7D), Color(0xFF6C5B7B)]),
                  cityName: "Toulouse",
                  minTemp: 10,
                  maxTemp: 40,
                  currentTemp: 45.2,
                  imagePath: 'assets/ex4/veryCloudy.png',
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  ));
}
class WeatherIcon extends StatelessWidget{
  final String? imagePath;
  const WeatherIcon ({super.key, required this.imagePath});
  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 25,
      backgroundColor: Colors.blueGrey,
      child: imagePath != null 
        ? ClipOval(
          child: Image.asset(imagePath!,
          height: 50, width: 50,
          fit: BoxFit.cover,),
        ) : null
    );
  }

}

class HalfCircleBackground extends StatelessWidget{
  final Gradient gradient;
  
  const HalfCircleBackground({super.key, required this.gradient});
  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.4,
      child: Transform.translate(offset: const Offset(0, 20),
        child: Container(
          width: 150,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.elliptical(150, 200)),
            gradient: gradient,
          ),
        ),
      )
    );
  }

}
class CityWeatherCard extends StatelessWidget {
  final Gradient gradient;
  final String? imagePath;
  final String cityName;
  final double minTemp;
  final double maxTemp;
  final double currentTemp;
  const CityWeatherCard({super.key, required this.gradient, this.imagePath, required this.cityName, required this.minTemp, required this.maxTemp, required this.currentTemp});

  @override
  Widget build(BuildContext context) {
    return PhysicalModel(
      color: Colors.transparent,
      elevation: 8,
      borderRadius: BorderRadius.circular(25),
      clipBehavior: Clip.antiAlias,
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          gradient: gradient, 
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(padding: EdgeInsets.all(15),
          child: Row(
            children: [
              Container(
                alignment: Alignment.topLeft,
                child: WeatherIcon(imagePath: imagePath),
              ),
              
              SizedBox(width: 15,),
              Container(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [  
                  Text(cityName, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white),),
                  Text("Min ${minTemp.toStringAsFixed(1)}°C", style: TextStyle(fontSize: 15, color: Colors.white),),
                  Text("Max ${maxTemp.toStringAsFixed(1)}°C", style: TextStyle(fontSize: 15, color: Colors.white),),
                  ]
                ),
              ),
              Spacer(),
              Stack(
                clipBehavior: Clip.none,
                
                children: [
                  Positioned(
                    right: -20,
                    top: -90,
                    child: HalfCircleBackground(gradient: gradient),
                  ),
                  
                  Text("${currentTemp.toStringAsFixed(1)}°C", style: TextStyle(fontSize: 25, color: Colors.white),),
                ],
              )

            ],
          ),
        )
      ),
    );
  }

}