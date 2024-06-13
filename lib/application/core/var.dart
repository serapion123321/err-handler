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
  static Function serverErrorHandler = (){};
  static Function badRequestHandler = (){};
  static Function notFoundErrorHandler = (){};
  static Function forbiddenErrorHandler = (){};
  static Function unauthorizedErrorHandler = (){};
  static Function unexpectedErrorHandler = (){};
}