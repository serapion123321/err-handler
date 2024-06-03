import 'package:dio/dio.dart';

class ErrorHandlerVar{
  static String tokenTelegramPrivate = '';
  static String chatIdTelegram = '';
  static String errorMessageFromBackend = '';
  static Function serverErrorHandler = (DioError er){};
  static Function badRequestHandler = (DioError er){};
  static Function notFoundErrorHandler = (DioError er){};
  static Function forbiddenErrorHandler = (DioError er){};
  static Function unauthorizedErrorHandler = (DioError er){};
  static Function unexpectedErrorHandler = (DioError er){};
}