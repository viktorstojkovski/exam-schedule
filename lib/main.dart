import 'package:material_ui/material_ui.dart';
import 'screens/home_screen.dart';

void main(){
  runApp(const Schedule());
}

class Schedule extends StatelessWidget{
  const Schedule({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Распоред за испити',
      home: HomeScreen(),
    );
  }
}