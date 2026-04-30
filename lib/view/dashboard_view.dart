import 'package:fit_life/controller/atividade_controller.dart';
import 'package:fit_life/widgets/bottom_bar.dart';
import 'package:fit_life/widgets/cabecalho.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: bottomBar(context, 1),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(18),
          //consumer => widget do provider que permite a modificação de estado
          child: Consumer<AtividadeController>(
            builder: (context, controller, child) {
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    cabecalho("Dashboard"),
                    SizedBox(height: 24),
                    Text(
                      "Veja seu progresso, ${controller.nomeUsuario}.",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 28),
                    Row(
                      children: [
                        Expanded(
                          child: _cardNumero(
                            "Concluídas",
                            controller.totalAtividadesConcluidas.toString(),
                            Colors.green,
                          ),
                        ),
                        SizedBox(width: 14),
                        Expanded(
                          child: _cardNumero(
                            "Pendentes",
                            controller.totalAtividadesPendentes.toString(),
                            Colors.orange,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 18),
                    _cardTempo(controller.tempoTotalFormatado),
                    SizedBox(height: 18),
                    _cardDificuldade(controller),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

Widget _cardNumero(String titulo, String valor, Color cor) {
  return Card(
    elevation: 3,
    child: Padding(
      padding: EdgeInsets.all(14),
      child: Column(
        children: [
          Text(
            titulo,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(valor, style: TextStyle(fontSize: 54, color: cor)),
        ],
      ),
    ),
  );
}

Widget _cardTempo(String tempo) {
  return Card(
    elevation: 3,
    child: Padding(
      padding: EdgeInsets.all(18),
      child: Column(
        children: [
          Text(
            "Tempo total",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(tempo, style: TextStyle(fontSize: 58)),
        ],
      ),
    ),
  );
}

Widget _cardDificuldade(AtividadeController controller) {
  return Card(
    elevation: 3,
    child: Padding(
      padding: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _porcentagem(
            "Fáceis",
            "${controller.porcentagemDificuldade("Fácil")}%",
            Colors.green,
          ),
          _porcentagem(
            "Médias",
            "${controller.porcentagemDificuldade("Média")}%",
            Colors.amber.shade800,
          ),
          _porcentagem(
            "Difíceis",
            "${controller.porcentagemDificuldade("Difícil")}%",
            Colors.red,
          ),
        ],
      ),
    ),
  );
}

Widget _porcentagem(String titulo, String valor, Color cor) {
  return Column(
    children: [
      Text(titulo, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      SizedBox(height: 6),
      Text(valor, style: TextStyle(fontSize: 30, color: cor)),
    ],
  );
}
