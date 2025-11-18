import 'package:flutter/material.dart';

class Detailspage extends StatelessWidget {

  const Detailspage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagina Detalles'), backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => goBack(context), 
          child: const Text('Go Back')),
      ),
    );
  }

  goBack(context){
    Navigator.pop(context);
  }
}