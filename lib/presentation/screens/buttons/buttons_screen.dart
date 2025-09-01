import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class ButtonsScreen extends StatelessWidget {

  static const  String name = 'buttons_screen';

  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Button Screen'),
      ),
      body: _ButtonsView(),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: () {
          context.pop();
        },
      ),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {

  final colors = Theme.of(context).colorScheme;

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 10, vertical: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {}, child: const Text('Elevated')),
              const ElevatedButton(onPressed: null, child: Text('Elevated Disabled')),
      
              ElevatedButton.icon(
                onPressed: () { }, 
                icon: Icon(Icons.access_alarm_rounded), 
                label: Text('Elevated Icon')
              ),

              
              FilledButton(onPressed: () {}, child: const Text('Filled')),
              FilledButton.icon(
                onPressed: () {}, 
                icon: const Icon(Icons.accessibility_new_outlined),
                label: Text('Filled Icon'),
              ),
              
              OutlinedButton(onPressed: () {}, child: const Text('Outline')),
              OutlinedButton.icon(
                onPressed: () {}, 
                icon: const Icon(Icons.ac_unit),
                label:const Text('Outline icon') 
              ),
              
              TextButton(onPressed: () {}, child: const Text('Text')),
              TextButton.icon(
                onPressed: () {}, 
                icon: const Icon(Icons.account_balance_wallet_outlined),
                label:const Text('Text icon') 
              ),

              CustomButtom(),


              IconButton(onPressed: () {}, icon: Icon(Icons.add_box)),
              IconButton(
                onPressed: () {}, 
                icon: Icon(Icons.add_box),
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(colors.primary),
                  iconColor: const WidgetStatePropertyAll(Colors.white)
                  ),
                ),              
          ],
        ),
      ),
    );
  }
}


class CustomButtom extends StatelessWidget {
  const CustomButtom({super.key});

  @override
  Widget build(BuildContext context) {

  final colors = Theme.of(context).colorScheme;

    return ClipRRect(
    borderRadius: BorderRadiusGeometry.circular(20),
      child: Material(
        color: colors.primary,
        child: InkWell(
          onTap: () {},
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text('Hola Mundo', style: TextStyle(color: Colors.white),)
            ),
        ),
      ),
    );
  }
}