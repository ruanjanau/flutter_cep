import 'dart:convert';

import 'package:flutter_cep/src/app/core/models/cep_model.dart';
import 'package:http/http.dart' as http;

class CepRepository {
  final String _url = 'https://viacep.com.br/ws/';
  final http.Client client;

  CepRepository({required this.client});

  Future<CepModel> getCep(String cep) async {
    final cleanCep = cep.replaceAll(RegExp(r'[^0-9]'), '');

    if (cleanCep.length != 8) {
      throw Exception('CEP inválido');
    }

    final uri = Uri.parse('$_url/$cleanCep/json');
    try {
      final response = await client.get(uri);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        if (jsonData.containsKey('erro')) {
          throw Exception(jsonData['Cep não encontrado']);
        }
        return CepModel.fromJson(jsonData);
      } else {
        throw Exception('Erro ao buscar CEP');
      }
    } catch (e) {
      throw Exception('Erro ao buscar CEP');
    }
  }
}
