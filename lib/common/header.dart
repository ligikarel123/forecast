import 'package:flutter/material.dart';

class Header extends StatelessWidget implements PreferredSizeWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text('Forecast'),
       centerTitle: true,);  
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}