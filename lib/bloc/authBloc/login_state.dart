sealed class LoginState {}

class LoginInitialState extends LoginState {}

class EmailInputChangedFailureState extends LoginState {
  final String validationMessage;

  EmailInputChangedFailureState({required this.validationMessage});
}

class EmailInputChangedSuccessState extends LoginState {
  EmailInputChangedSuccessState();
}

class LoginLoadingState extends LoginState {}

class LoginSuccessState extends LoginState {}

class LoginFailureState extends LoginState {
  final String errorMessage;

  LoginFailureState(this.errorMessage);
}
