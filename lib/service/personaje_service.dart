import 'package:dio/dio.dart';
import 'package:ejemplo1/config/constants/environment.dart';
import 'package:ejemplo1/models/personaje_model.dart';

class PersonajeService {
  final dio  =  Dio();

  Future<List<PersonajeModel>> obtenerPersonajes()async{
    final respuesta = await dio.get('${Environment.apiUrl}/characters');
    final List<dynamic> items = respuesta.data['items'];
    return items.map((item){
      return PersonajeModel.fromJson(item);
    }).toList();
  }
}