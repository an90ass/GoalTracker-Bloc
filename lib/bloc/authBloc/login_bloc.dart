import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitialState()) {
    on<LoginSubmittedEvent>(_onloginSubmit);
    on<LoginEmailChangedEvent>(_onEmailChanged);
  }
  FutureOr<void> _onloginSubmit(
    LoginSubmittedEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoadingState());
    
    try {
      if (event.email == "anas@gmail.com" && event.password == "1234") {
        emit(LoginSuccessState());
      } else {
        emit(LoginFailureState("Invalid email or password"));
      }
    } catch (e) {
      emit(LoginFailureState("Something went wrong"));
    }
  }

  FutureOr<void> _onEmailChanged(
    LoginEmailChangedEvent event,
    Emitter<LoginState> emit,
  ) {
    final email = event.email;

    if (!email.contains('@') || email.contains(' ') ) {
      emit(
        EmailInputChangedFailureState(validationMessage: "Please Enter Valid Email"),
      );
    }else{
       emit(
        EmailInputChangedSuccessState(),
      );
    }
  }
}
