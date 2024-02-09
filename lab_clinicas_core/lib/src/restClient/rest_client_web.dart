import 'package:dio/browser.dart';
import 'package:dio/dio.dart';
import 'package:lab_clinicas_core/src/restClient/interceptors/auth_interceptors.dart';

final class RestClient extends DioForBrowser {
  RestClient(String baseUrl)
      : super(
          BaseOptions(
            // baseUrl: 'http://192.168.3.52:8080', // casa
            // baseUrl: 'http://192.168.10.48:8080', // trabalho
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        ) {
    interceptors.addAll({
      LogInterceptor(requestBody: true, responseBody: true),
      AuthInterceptors(),
    });
  }

  RestClient get auth {
    options.extra['DIO_AUTH_KEY'] = true;
    return this;
  }

  RestClient get unAuth {
    options.extra['DIO_AUTH_KEY'] = false;
    return this;
  }
}
