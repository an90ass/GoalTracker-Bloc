sealed class LoginEvent {}

class LoginEmailChangedEvent extends LoginEvent {
  final String email;
  LoginEmailChangedEvent({required this.email});
}

class LoginPasswordChangedEvent extends LoginEvent {
  final String password;
  LoginPasswordChangedEvent(this.password);
}

class LoginSubmittedEvent extends LoginEvent {
  final String email;
  final String password;
  LoginSubmittedEvent({required this.email, required this.password});
}

class LoginLoadingEvent extends LoginEvent {}

class LoginSuccessEvent extends LoginEvent {}

class LoginFailureEvent extends LoginEvent {
  final String errorMessage;
  LoginFailureEvent(this.errorMessage);
}

class LogoutRequested extends LoginEvent {}
