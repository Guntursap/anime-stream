import 'package:animes/blocs/login/login_bloc.dart';
import 'package:animes/screens/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  final String email;

  const HomePage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => BlocProvider(
                      create: (_) => LoginBloc(), child: const LoginPage())));
        },
        child: const Icon(Icons.logout),
      ),
      body: Center(child: Text('Welcome, $email!')),
    );
  }
}
