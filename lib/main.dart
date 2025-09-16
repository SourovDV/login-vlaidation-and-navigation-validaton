import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:navigator_project/Routers/routerPage.dart';


void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: RouterPage().router,
    );
  }
}


