class ErrorHandlerVar{
  static String tokenTelegramPrivate = '';
  static String chatIdTelegram = '';
  static String errorMessageFromBackend = '';
  static Function serverErrorHandler = (){};
  static Function badRequestHandler = (){};
  static Function notFoundErrorHandler = (){};
  static Function forbiddenErrorHandler = (){};
  static Function unauthorizedErrorHandler = (){};
  static Function unexpectedErrorHandler = (){};
}