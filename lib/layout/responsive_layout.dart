import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {

  final Widget appBar;
  final Widget drawer;
  const ResponsiveLayout({super.key , required this.appBar , required this.drawer});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context , constraints){
        if(constraints.maxWidth > 600){
           return appBar;
        }
        else{
           return drawer;
        }
    });
  }
}
