import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_task/cubit/task_cubit.dart';
import 'package:todo_task/screens/home_screen.dart';

void main(){
  runApp(
    BlocProvider(
        create: (_)=>TaskCubit(),
        child: MyApp(),

    ),
  );
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Home(),
      debugShowCheckedModeBanner: false,
    );
  }


}