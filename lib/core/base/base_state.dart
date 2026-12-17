
import 'package:equatable/equatable.dart';

abstract class BaseState<T> extends Equatable {
  const BaseState();
}

class BaseInitial<T> extends BaseState<T> {
  const BaseInitial();

  @override
  List<Object?> get props => [];
}

class BaseLoading<T> extends BaseState<T> {
  const BaseLoading();

  @override
  List<Object?> get props => [];
}

class BaseSuccess<T> extends BaseState<T> {
  final T data;

  const BaseSuccess(this.data);

  @override
  List<Object?> get props => [data];
}

class BaseFailure<T> extends BaseState<T> {
  final String message;

  const BaseFailure(this.message);

  @override
  List<Object?> get props => [message];
}
