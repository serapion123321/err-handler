import 'package:error_handler/application/core/var.dart';

class Initialization{

  Future<void> setTelegram(String tokenTelegramPrivate, String chatIdTelegram) async {
    ErrorHandlerVar.tokenTelegramPrivate = tokenTelegramPrivate;
    ErrorHandlerVar.chatIdTelegram = chatIdTelegram;
  }

  Future<void> setDeviceData(String device, String appVersion) async {
    ErrorHandlerVar.device = device;
    ErrorHandlerVar.appVersion = appVersion;
  }

  Future<void> setErrorMessageFromBackend(String e) async {
    ErrorHandlerVar.errorMessageFromBackend = e;
  }
  //
  // Future<void> setServerErrorHandler(Function serverErrorHandler) async {
  //   ErrorHandlerVar.serverErrorHandler = serverErrorHandler;
  // }
  //
  // Future<void> setBadRequestHandler(Function badRequestHandler) async {
  //   ErrorHandlerVar.badRequestHandler = badRequestHandler;
  // }
  //
  // Future<void> setNotFoundErrorHandler(Function notFoundErrorHandlerFunc) async {
  //   ErrorHandlerVar.notFoundErrorHandler = notFoundErrorHandlerFunc;
  // }
  //
  // Future<void> setForbiddenErrorHandler(Function forbiddenErrorHandlerFunc) async {
  //   ErrorHandlerVar.forbiddenErrorHandler = forbiddenErrorHandlerFunc;
  // }
  //
  // Future<void> setUnauthorizedErrorHandler(Function unauthorizedErrorHandlerFunc) async {
  //   ErrorHandlerVar.unauthorizedErrorHandler = unauthorizedErrorHandlerFunc;
  // }
  //
  // Future<void> setUnexpectedErrorHandler(Function unexpectedErrorHandler) async {
  //   ErrorHandlerVar.unexpectedErrorHandler = unexpectedErrorHandler;
  // }
}