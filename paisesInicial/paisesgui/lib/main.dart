import 'package:flutter/material.dart';
import 'package:paisesgui/providers/paises_providers.dart';
import 'package:paisesgui/themes/tema_paises.dart';
import 'package:paisesgui/ui/screens/continentes_screen.dart';
import 'package:paisesgui/ui/screens/login_screen.dart';
import 'package:provider/provider.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => PaisesProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Material App',
        theme: temaPaises,
        home: ContinentesScreen(),
      ),
    );
  }
}
