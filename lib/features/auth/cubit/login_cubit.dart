import 'package:firebase_auth/firebase_auth.dart';
import 'package:majlis_app/features/auth/data/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState>{
  LoginCubit(this._repo) : super(LoginInitial());
  final AuthRepository _repo;

  // الدخول ب الايميل 
  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(LoginLoading());
    try {
      await _repo.loginWithEmail(email, password);
      emit(LoginSuccess());
    } on FirebaseAuthException catch (e) {
      emit(LoginFailure(_message(e.code)));
      
    } catch (e){
      emit( LoginFailure("صار خطأ, حاول مرة اخرى"));
    }
  }



  // هنا سوينا سويتش لرسائل الاخطاء عشان تكون مفهومه للمستخدم 

  String _message(String code){
    switch (code){
      case 'invalid-credential': 
      case 'wrong-password':
      case 'user-not-found':
      return "البريد او كلمة المرور غير صحيحة";

      case 'invalid-email':
      return "البريد الاكتروني غير صحيح";

      case "too-many-requests":
      return "محاولات كثيرة , انتظر شوي وحاول";
      case 'network-request-failed': 
      return "تأكد من اتصالك بالانترنت";
      default:
      return "صار خطاء, حاول مره اخرى";
    }
  }
}