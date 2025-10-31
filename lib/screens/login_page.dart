import 'package:animes/blocs/login/login_bloc.dart';
import 'package:animes/blocs/login/login_event.dart';
import 'package:animes/blocs/login/login_state.dart';
import 'package:animes/screens/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<LoginBloc>();
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocListener<LoginBloc, LoginState>(
          listener: (context, state) {
            if (!state.isLoading && state.errorMessage == '' && state.isLogin) {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (_) => HomePage(
                            email: state.email,
                          )));
            } 
          },
          child: BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              return Column(
                children: [
                  TextField(
                    onChanged: (value) => bloc.add(LoginEmailChanged(value)),
                    decoration: const InputDecoration(labelText: "Email"),
                  ),
                  TextField(
                    obscureText: true,
                    onChanged: (value) => bloc.add(LoginPasswordChanged(value)),
                    decoration: const InputDecoration(labelText: "Password"),
                  ),
                  const SizedBox(height: 20),
                  if (state.errorMessage != '')
                    Text(
                      state.errorMessage,
                      style: const TextStyle(color: Colors.red),
                    ),
                  state.isLoading
                      ? const CircularProgressIndicator()
                      : ElevatedButton(
                          onPressed: state.isValid
                              ? () => bloc.add(LoginSubmitted())
                              : null,
                          child: const Text("Login"),
                        )
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
