import 'package:flutter/material.dart';

enum IconPosition {left, right}
enum ButtonType {primary, secondary, disabled}
void main() {
  runApp(MaterialApp(
    home: Scaffold(
      body: Container(
        margin: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Custom Buttons",
            style: TextStyle(fontSize: 25),),
            SizedBox(height: 20,),
            CustomButton(label: "Submit", icon: Icons.check),
            SizedBox(height: 20,),
            CustomButton(label: "Time", icon: Icons.access_alarm, iconPosition: IconPosition.right, buttonType: ButtonType.secondary),
            SizedBox(height: 20,),
            CustomButton(label: "Account", icon: Icons.account_tree, iconPosition: IconPosition.right, buttonType: ButtonType.disabled,)
          ],
        ),
      ),
    ),
  ));
}

class CustomButton extends StatelessWidget{
  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType buttonType;
  const CustomButton({super.key, required this.label, required this.icon, this.iconPosition = IconPosition.left, this.buttonType = ButtonType.primary});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: buttonType == ButtonType.primary 
          ? Colors.blue : 
          buttonType == ButtonType.secondary 
            ? Colors.green 
            : Colors.grey,
        borderRadius: BorderRadius.circular(20)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children:  iconPosition == IconPosition.left 
          ? [
            Icon(icon),
            const SizedBox(width: 6),
            Text(label),
          ] :
          [
            Text(label),
            const SizedBox(width: 6),
            Icon(icon,)
          ],
      ),
    );
  }

}