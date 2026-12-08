import 'package:ejemplo1/pages/basico_page.dart';
import 'package:ejemplo1/pages/contador_page.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Diseño Basico',
      initialRoute: 'basico',
      routes: {
        'basico' : (BuildContext context) => BasicoPage(),
        'counter' : (BuildContext context) => ContadorPage()
      },
    );
  }
}
