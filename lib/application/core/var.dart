import 'package:dio/dio.dart';

class ErrorHandlerVar{
  /// Key
  static String tokenTelegramPrivate = '';
  static String chatIdTelegram = '';
  static String errorMessageFromBackend = '';

  /// Device Data
  static String device = '';
  static String appVersion = '';

  /// Function StandAlone
  static Function<void> serverErrorHandler;
  static Function<void> badRequestHandler;
  static Function<void> notFoundErrorHandler;
  static Function<void> forbiddenErrorHandler;
  static Function<void> unauthorizedErrorHandler;
  static Function<void> unexpectedErrorHandler;
}