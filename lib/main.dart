import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weatherapp/presentation/screens/home/cubit/home_cubit.dart';
import 'package:weatherapp/presentation/screens/home/home.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => HomeCubit(), // provide Cubit globally
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHome(),
    );
  }
}
