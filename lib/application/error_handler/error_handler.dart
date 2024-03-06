library error_handler;

import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:error_handler/application/core/var.dart';
import 'package:flutter/foundation.dart';

class ErrorHandler {
  /// Function when something error
  /// 200 OK - The request has succeeded.
  /// 201 Created - The request has been fulfilled and a new resource has been created.
  /// 204 No Content - The server successfully processed the request but there is no content to return.
  /// 400 Bad Request - The server cannot process the request due to a client error.
  /// 401 Unauthorized - The request requires user authentication.
  /// 403 Forbidden - The server understood the request, but refuses to authorize it.
  /// 404 Not Found - The server cannot find the requested resource.
  /// 405 Method Not Allowed - The request method is not supported for the requested resource.
  /// 500 Internal Server Error - The server encountered an unexpected condition which prevented it from fulfilling the request.
  /// 503 Service Unavailable - The server is currently unable to handle the request due to temporary overloading or maintenance of the server.

  Future<void> errorReport(
      {DioError? dioError,
        DioErrorType? errorType,
        String? messageToUser,
        Function? serverErrorHandler,
        Function? notFoundErrorHandler,
        Function? badRequestHandler,
        Function? forbiddenErrorHandler,
        Function? timeoutErrorHandler,
        Function? unauthorizedErrorHandler,
        Function? unexpectedErrorHandler,
      }) async {
    try {
      switch (errorType) {
        case DioErrorType.connectTimeout:
        case DioErrorType.receiveTimeout:
        case DioErrorType.sendTimeout:

        /// connection timeout from client
          timeoutErrorHandler;
          sendTelegram(
              tokenPrivate: ErrorHandlerVar.tokenTelegramPrivate,
              chatId: ErrorHandlerVar.chatIdTelegram,
              url: dioError?.response?.requestOptions.path,
              statusCode: 0,
              statusMessage: "ServerTimeOut",
              statusNote: "Server Time Out With Type : ${errorType.toString()}",
              paramBody: '');
          break;
        case DioErrorType.response:
        /// use dioError if not null
          if (dioError?.error != null) {
            if (dioError?.response?.statusCode == 500 ||
                dioError?.response?.statusCode == 502 ||
                dioError?.response?.statusCode == 503 ||
                dioError?.response?.statusCode == 504) {
              /// 500 || 502 || 504
              serverErrorHandler ?? ErrorHandlerVar.serverErrorHandler;
            } else if (dioError?.response?.statusCode == 400) {
              /// 400
              badRequestHandler ?? ErrorHandlerVar.badRequestHandler;
            } else if (dioError?.response?.statusCode == 404) {
              /// 404
              notFoundErrorHandler ?? ErrorHandlerVar.notFoundErrorHandler;
            } else if (dioError?.response?.statusCode == 403) {
              /// 403
              forbiddenErrorHandler ?? ErrorHandlerVar.forbiddenErrorHandler;
            } else if(dioError?.response?.statusCode == 401){
              /// 401
              unauthorizedErrorHandler ?? ErrorHandlerVar.unauthorizedErrorHandler;
            } else {
              unexpectedErrorHandler ?? ErrorHandlerVar.unexpectedErrorHandler;
            }
            if(kDebugMode){
              log("DioError type: $errorType");
            }
            sendTelegram(
                tokenPrivate: ErrorHandlerVar.tokenTelegramPrivate,
                chatId: ErrorHandlerVar.chatIdTelegram,
                url: dioError?.response?.requestOptions.path,
                statusCode: dioError?.response?.statusCode ?? 0,
                statusMessage: messageToUser ??
                    "Maaf terjadi kesalahan",
                statusNote: dioError?.message,
                paramBody: dioError?.response?.requestOptions.data.toString());
          } else {
            /// unexpected error
            unexpectedErrorHandler ?? ErrorHandlerVar.unexpectedErrorHandler;
            log("DioError type: $errorType");
            sendTelegram(
                tokenPrivate: ErrorHandlerVar.tokenTelegramPrivate,
                chatId: ErrorHandlerVar.chatIdTelegram,
                url: '',
                statusCode: 0,
                statusMessage: "Terjadi Unexpected Error",
                statusNote: dioError?.message,
                paramBody: '');
          }
          break;
        case DioErrorType.other:
          if(dioError?.error != null){
            sendTelegram(
                tokenPrivate: ErrorHandlerVar.tokenTelegramPrivate,
                chatId: ErrorHandlerVar.chatIdTelegram,
                url: dioError?.response?.requestOptions.path,
                statusCode: dioError?.response?.statusCode ?? 0,
                statusMessage: "Terjadi Unexpected Error",
                statusNote: dioError?.message,
                paramBody: '');
          } else {
            sendTelegram(
                tokenPrivate: ErrorHandlerVar.tokenTelegramPrivate,
                chatId: ErrorHandlerVar.chatIdTelegram,
                url: '',
                statusCode: 0,
                statusMessage: "Terjadi Unexpected Error",
                statusNote: dioError?.message,
                paramBody: '');
          }
        default:
          log("DioError type: $errorType");
      }
    } catch (er) {
      log("Error Report Failed, Error: $er");
    }
  }

  Future<void> sendTelegram(
      {url,
        statusCode,
        statusMessage,
        statusNote,
        String? paramBody,
        required String tokenPrivate,
        required String chatId}) async {
    try {
      Dio().post(
        "https://api.telegram.org/$tokenPrivate/sendMessage?chat_id=$chatId&text=url: <b>$url</b>;\nerror_code: <b>$statusCode</b>;\nerror_message: <b>$statusMessage</b>;\nerror_note: <b>$statusNote</b>;\nparamBody: <b>$paramBody</b>;&parse_mode=html",
      );
    } catch (er) {
      log(er.toString());
    }
  }
}
