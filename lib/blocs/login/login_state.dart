class LoginState {
  final String email;
  final String password;
  final bool isLoading;
  final String errorMessage;
  final bool isLogin;
  bool get isValid => email.isNotEmpty && password.isNotEmpty;

  LoginState({
    this.email = '',
    this.password = '',
    this.isLoading = false,
    this.isLogin = false,
    this.errorMessage = '',
  });

  LoginState copyWith({
    String? email,
    String? password,
    bool? isLoading,
    bool? isLogin,
    String? errorMessage,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      isLogin: isLogin ?? this.isLogin,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  factory LoginState.initial() {
    return LoginState(
      email: '',
      password: '',
      isLogin: false,
    );
  }
}
