import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AppStarted>(_onAppStarted);
    on<ToggleRole>(_onToggleRole);
    // Login and Register handlers will go here
  }

  void _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    // Simulate a splash delay or check Firebase session
    await Future.delayed(const Duration(seconds: 2));
    emit(Unauthenticated(selectedRole: UserRole.buyer));
  }

  void _onToggleRole(ToggleRole event, Emitter<AuthState> emit) {
    if (state is Unauthenticated) {
      emit(Unauthenticated(selectedRole: event.role));
    }
  }
}