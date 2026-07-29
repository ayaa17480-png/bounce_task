import 'provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (context) => ColorProvider(),
    child: const MaterialApp(home: HomeScreen()),),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [Consumer<ColorProvider>(
          builder: (context, provider, child) {
            return Container(width: 200, height: 200,
              color: provider.myColor,);
          },
        ),
          SizedBox(height: 20),
          ElevatedButton(onPressed: () {
            Provider.of<ColorProvider>(context, listen: false).changeRandomly();
          },
            child: Text('random color'),
          ),
          ElevatedButton(
            onPressed: () {Provider.of<ColorProvider>(context, listen: false).resetToOriginal();
            },
            child: Text('reset'),
          ),],
      ),
    ),);
  }
}