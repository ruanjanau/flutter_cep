import 'dart:convert';

class CepModel {
  final String cep;
  final String logradouro;
  final String complemento;
  final String bairro;
  final String localidade;
  final String estado;
  final String uf;
  final String ibge;
  final String gia;

  const CepModel({
    required this.cep,
    required this.logradouro,
    required this.complemento,
    required this.bairro,
    required this.localidade,
    required this.estado,
    required this.uf,
    required this.ibge,
    required this.gia,
  });

  factory CepModel.fromJson(Map<String, dynamic> json) => CepModel(
    cep: json['cep'] ?? '',
    logradouro: json['logradouro'],
    complemento: json['complemento'] ?? '',
    bairro: json['bairro'] ?? '',
    localidade: json['localidade'] ?? '',
    estado: json['estado'] ?? '',
    uf: json['uf'] ?? '',
    ibge: json['ibge'] ?? '',
    gia: json['gia'] ?? '',
  );

  Map<String, dynamic> toJson() => {
    'cep': cep,
    'logradouro': logradouro,
    'complemento': complemento,
    'bairro': bairro,
    'localidade': localidade,
    'estado': estado,
    'uf': uf,
    'ibge': ibge,
    'gia': gia,
  };

  @override
  String toString() {
    return jsonEncode(toJson());
  }
}
