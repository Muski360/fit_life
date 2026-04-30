import 'package:fit_life/controller/atividade_controller.dart';
import 'package:fit_life/model/atividade.dart';
import 'package:fit_life/widgets/bottom_bar.dart';
import 'package:fit_life/widgets/cabecalho.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AtividadeView extends StatefulWidget {
  const AtividadeView({super.key});

  @override
  State<AtividadeView> createState() => _AtividadeViewState();
}

class _AtividadeViewState extends State<AtividadeView> {
  //controladores dos Inputs
  final TextEditingController _nomeInput = TextEditingController();
  final TextEditingController _tempoInput = TextEditingController();
  String _dificuldadeInput = "Fácil";

  @override
  void dispose() {
    _nomeInput.dispose();
    _tempoInput.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //controller das funções do crud para operar no build
    final atividadeController = Provider.of<AtividadeController>(context);

    return Scaffold(
      bottomNavigationBar: bottomBar(context, 0),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        onPressed: () {
          _abrirModalCadastro(context, atividadeController);
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(18),
          child: Column(
            children: [
              cabecalho("Exercícios"),
              SizedBox(height: 20),
              Expanded(
                child: atividadeController.atividades.isEmpty
                    ? Center(child: Text("Nenhum exercício foi adicionado"))
                    : ListView.builder(
                        itemCount: atividadeController.atividades.length,
                        itemBuilder: (context, index) {
                          //sera construido algo para cada elemento da lista
                          final atividade =
                              atividadeController.atividades[index];

                          return _cardAtividade(
                            atividade: atividade,
                            concluir: () {
                              atividadeController.atualizarAtividade(index);
                            },
                            deletar: () {
                              atividadeController.deletarAtividade(index);
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _abrirModalCadastro(
    BuildContext context,
    AtividadeController atividadeController,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateModal) {
            return AlertDialog(
              title: Text("Adicionar exercício"),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _nomeInput,
                      decoration: InputDecoration(
                        labelText: "Nome",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: _dificuldadeInput,
                      decoration: InputDecoration(
                        labelText: "Dificuldade",
                        border: OutlineInputBorder(),
                      ),
                      items: [
                        DropdownMenuItem(value: "Fácil", child: Text("Fácil")),
                        DropdownMenuItem(value: "Média", child: Text("Média")),
                        DropdownMenuItem(
                          value: "Difícil",
                          child: Text("Difícil"),
                        ),
                      ],
                      onChanged: (value) {
                        setStateModal(() {
                          _dificuldadeInput = value!;
                        });
                      },
                    ),
                    SizedBox(height: 12),
                    TextField(
                      controller: _tempoInput,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Tempo em minutos",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Cancelar"),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    int tempo = int.tryParse(_tempoInput.text) ?? 0;

                    atividadeController.criarAtividade(
                      _nomeInput.text,
                      _dificuldadeInput,
                      tempo,
                    );

                    _nomeInput.clear();
                    _tempoInput.clear();
                    _dificuldadeInput = "Fácil";
                    Navigator.pop(context);
                  },
                  child: Text("Salvar"),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

Widget _cardAtividade({
  required Atividade atividade,
  required VoidCallback concluir,
  required VoidCallback deletar,
}) {
  return Card(
    color: Colors.green.shade100,
    elevation: 3,
    margin: EdgeInsets.only(bottom: 14),
    child: Padding(
      padding: EdgeInsets.all(14),
      child: Row(
        children: [
          Icon(_iconeAtividade(atividade.nome), size: 42),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  atividade.nome,
                  style: TextStyle(
                    fontSize: 20,
                    decoration: atividade.concluida
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                SizedBox(height: 6),
                _dificuldade(atividade.dificuldade),
                SizedBox(height: 6),
                Text("${atividade.tempoMinutos} min"),
              ],
            ),
          ),
          IconButton(
            onPressed: concluir,
            icon: Icon(
              atividade.concluida
                  ? Icons.check_box
                  : Icons.check_box_outline_blank,
              color: Colors.green.shade900,
              size: 34,
            ),
          ),
          IconButton(
            onPressed: deletar,
            icon: Icon(Icons.delete, color: Colors.red, size: 32),
          ),
        ],
      ),
    ),
  );
}

Widget _dificuldade(String dificuldade) {
  Color cor = Colors.green;

  if (dificuldade == "Média") cor = Colors.amber.shade800;
  if (dificuldade == "Difícil") cor = Colors.red;

  return Container(
    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 5),
    decoration: BoxDecoration(
      color: cor.withValues(alpha: 0.25),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      dificuldade,
      style: TextStyle(color: cor, fontWeight: FontWeight.bold),
    ),
  );
}

IconData _iconeAtividade(String nome) {
  String nomeMinusculo = nome.toLowerCase();

  if (nomeMinusculo.contains("caminhada")) return Icons.directions_walk;
  if (nomeMinusculo.contains("corrida")) return Icons.directions_run;
  if (nomeMinusculo.contains("alongamento")) return Icons.accessibility_new;

  return Icons.fitness_center;
}