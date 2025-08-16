import 'package:flutter/material.dart';
import 'package:flutter_cep/src/app/core/models/cep_model.dart';
import 'package:flutter_cep/src/app/modules/views/home/widgets/address_widget.dart';
import 'package:http/http.dart' as http;
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../core/repositories/cep_repository.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final repository = CepRepository(client: http.Client());
  final cepController = TextEditingController();
  final formatter = MaskTextInputFormatter(
    mask: '#####-###',
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );
  String? errorText;
  CepModel? cepModel;
  bool isLoading = false;

  Future<void> getAddress() async {
    setState(() {
      isLoading = true;
      errorText = null;
      cepModel = null;
    });
    final cep = cepController.text.trim();

    if (cep.isEmpty) {
      setState(() {
        errorText = 'CEP não encontrado!';
      });
    }

    try {
      final address = await repository.getCep(cep);
      setState(() {
        errorText = null;
        cepModel = address;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorText = 'Erro ao buscar CEP';
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    cepController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consulta de CEP'),
        leading: Icon(Icons.location_city),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 24.0,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.primary.withValues(alpha: 0.1),
                      theme.colorScheme.secondary.withValues(alpha: 0.5),
                    ],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  spacing: 4.0,
                  children: [
                    Icon(
                      Icons.search_rounded,
                      size: 48,
                      color: theme.colorScheme.primary,
                    ),
                    Text(
                      'Busque por qualquer CEP',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Digite o CEP abaixo para buscar informações.',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),

              TextField(
                keyboardType: TextInputType.number,
                controller: cepController,
                inputFormatters: [formatter],
                maxLength: 9,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.location_on_outlined),
                  labelText: 'CEP',
                  hintText: 'Digite o CEP abaixo (ex: 12345-678)',
                  counterText: ' ',
                ),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: isLoading
                    ? Center(
                        child: Container(
                          height: 50,
                          width: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: theme.colorScheme.primary.withValues(
                              alpha: 0.1,
                            ),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Buscando CEP...',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    : ElevatedButton.icon(
                        onPressed: getAddress,
                        label: Text('Buscar CEP'),
                        icon: Icon(Icons.search),
                      ),
              ),
              if (errorText != null)
                Container(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: theme.colorScheme.error.withValues(alpha: 0.1),
                    border: Border.all(
                      color: theme.colorScheme.error.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline_rounded,
                        size: 24,
                        color: theme.colorScheme.error,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        errorText ?? '',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ],
                  ),
                ),
              Visibility(
                visible: cepModel != null,
                child: AnimatedOpacity(
                  opacity: cepModel != null ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: AddressWidget(
                    cepModel: cepModel,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
