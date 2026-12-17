
import 'package:flutter_bloc/flutter_bloc.dart';

import 'base_state.dart';

abstract class BaseCubit<T> extends Cubit<BaseState<T>> {
  BaseCubit() : super(const BaseInitial());

  void showLoading() {
    emit(const BaseLoading());
  }

  void showSuccess(T data) {
    emit(BaseSuccess(data));
  }

  void showFailure(String message) {
    emit(BaseFailure(message));
  }
}
