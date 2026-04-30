import 'package:fit_life/controller/atividade_controller.dart';
import 'package:fit_life/widgets/bottom_bar.dart';
import 'package:fit_life/widgets/cabecalho.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ConfiguracaoView extends StatefulWidget {
  const ConfiguracaoView({super.key});

  @override
  State<ConfiguracaoView> createState() => _ConfiguracaoViewState();
}

class _ConfiguracaoViewState extends State<ConfiguracaoView> {
  final TextEditingController _nomeInput = TextEditingController();
  bool _carregouNome = false;

  @override
  void dispose() {
    _nomeInput.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final atividadeController = Provider.of<AtividadeController>(context);

    if (!_carregouNome) {
      _nomeInput.text = atividadeController.nomeUsuario;
      _carregouNome = true;
    }

    return Scaffold(
      bottomNavigationBar: bottomBar(context, 2),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              cabecalho("Configurações"),
              SizedBox(height: 32),
              Text("Nome de usuário", style: TextStyle(fontSize: 28)),
              SizedBox(height: 10),
              TextField(
                controller: _nomeInput,
                decoration: InputDecoration(
                  hintText: "Digite seu nome...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  suffixIcon: IconButton(
                    //atualiza o nome do usuário pelo provider
                    onPressed: () {
                      atividadeController.alterarNomeUsuario(_nomeInput.text);
                      FocusScope.of(context).unfocus();
                    },
                    icon: Icon(Icons.check, color: Colors.green),
                  ),
                ),
              ),
              SizedBox(height: 24),
              Divider(thickness: 1.4, color: Colors.black54),
              Spacer(),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.all(18),
                ),
                onPressed: () {
                  atividadeController.resetarDados();
                  _nomeInput.text = atividadeController.nomeUsuario;
                },
                icon: Icon(Icons.refresh),
                label: Text("Resetar dados", style: TextStyle(fontSize: 22)),
              ),
              SizedBox(height: 26),
            ],
          ),
        ),
      ),
    );
  }
}
