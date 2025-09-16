import 'package:flutter/material.dart';

class details extends StatelessWidget {
  const details({super.key, required this.titless, required this.authorss, required this.idss, required this.detailss});
  final String titless;
  final String authorss;
  final int idss;
  final String detailss;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text(detailss),
    );
  }
}
