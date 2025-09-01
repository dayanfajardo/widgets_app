import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class CardsScreen extends StatelessWidget {

  static const  String name = 'cards_screen';

  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {

  //Se que son pantallas porque tiene un scaffold
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cards Screen'),
      ),
      body: Placeholder(),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () {
          context.pop();
        },
      ),
    );
  }
}

