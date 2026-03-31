part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class AuthCheckRequested extends AuthEvent {}
class AppStarted extends AuthEvent {}
class ToggleRole extends AuthEvent {
  final UserRole role;

  ToggleRole(this.role);
}

class LoginRequested extends AuthEvent {
  final String email, password;

  LoginRequested(this.email, this.password);
}
class RegisterSubmitted extends AuthEvent {
  final String email, password;

  RegisterSubmitted(this.email, this.password);
}

class LogoutRequested extends AuthEvent {}
