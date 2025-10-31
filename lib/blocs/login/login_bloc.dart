import 'package:animes/blocs/login/login_event.dart';
import 'package:animes/blocs/login/login_state.dart';
import 'package:bloc/bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState>{
  LoginBloc() : super(LoginState.initial()) {
    on<LoginEmailChanged>((event, emit) {
      emit(state.copyWith(email: event.email));
    });

    on<LoginPasswordChanged>((event, emit) {
      emit(state.copyWith(password: event.password));
    });

    on<LoginSubmitted>((event, emit) async {
      emit(state.copyWith(isLoading: true, errorMessage: ''));
      await Future.delayed(const Duration(seconds: 2));
      if (state.email == 'test@email.com' && state.password == '1234') {
        emit(state.copyWith(
          isLoading: false,
          isLogin: true,
        ));
      } else {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: 'Email atau password salah',
        ));
      }
    });
  }
}