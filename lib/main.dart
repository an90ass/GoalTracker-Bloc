import 'package:basicgoaltracker/bloc/authBloc/login_bloc.dart';
import 'package:basicgoaltracker/bloc/goal_bloc.dart';
import 'package:basicgoaltracker/screens/home.dart';
import 'package:basicgoaltracker/screens/loginScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
  
    // ==> Bubit
    /*
     BlocProvider(
      create: (context) => GoalCubit(),
      child: const GoalTrackerApp(),
     ),
*/
    // ==> Bloc
   
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => GoalBloc()),
        BlocProvider(create: (context) => LoginBloc()),
      ],
      child: const GoalTrackerApp(),
    ),

  );
}

class GoalTrackerApp extends StatelessWidget {
  const GoalTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Goal Tracker',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.light,
        ),
      ),
      home: const LoginScreen()//HomeScreen(),
    );
  }
}
