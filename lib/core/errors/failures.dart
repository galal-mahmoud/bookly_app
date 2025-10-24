import 'package:dio/dio.dart';

abstract class Failures {

  final String errorMessage;

  Failures({required this.errorMessage});


}

class ServerFailure extends Failures{
  ServerFailure({required super.errorMessage});

  factory ServerFailure.fromDioException(DioException dioException){
    switch(dioException.type){
      case DioExceptionType.connectionTimeout:
        return ServerFailure(errorMessage: 'Connection timeout with ApiServer');
      case DioExceptionType.sendTimeout:
        return ServerFailure(errorMessage: 'Send timeout with ApiServer');
      case DioExceptionType.receiveTimeout:
        return ServerFailure(errorMessage: 'Receive timeout with ApiServer');
      case DioExceptionType.badCertificate:
        return ServerFailure(errorMessage: 'Bad Certificate with ApiServer');
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(dioException.response!.statusCode!, dioException.response!.data);
      case DioExceptionType.cancel:
        return ServerFailure(errorMessage: 'Request to ApiServer was Canceled');
      case DioExceptionType.connectionError:
        if(dioException.message!.contains('SocketException')){
          return ServerFailure(errorMessage: 'No Internet Connection');
        }
        else{
          return ServerFailure(
              errorMessage: 'No Internet Connection');
        }
      case DioExceptionType.unknown:
        return ServerFailure(errorMessage: 'Unexpected error, Please try again');
      }
  }

  factory ServerFailure.fromResponse(int statusCode, Map response){
    if(statusCode == 400 || statusCode == 401 || statusCode == 403 ){
      return ServerFailure(errorMessage: response['error']['message']);
    }else if(statusCode == 404){
      return ServerFailure(errorMessage: 'Your request not found, Please try later');
    }else if(statusCode == 500){
      return ServerFailure(errorMessage: 'Internal Server error, Please try later');
    }else{
      return ServerFailure(errorMessage: 'Opps there was an error, Please try later');
    }
  }
}