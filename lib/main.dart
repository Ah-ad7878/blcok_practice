import 'package:blcok_practice/Bloc/counter_bloc.dart';
import 'package:blcok_practice/counter_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(BlocProvider(create: (context) => CounterBloc(), child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Practice Bloc in Flutter',
      debugShowCheckedModeBanner: false,
      home: CounterUi(),
    );
  }
}
