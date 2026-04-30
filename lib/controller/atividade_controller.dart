import 'package:fit_life/model/atividade.dart';
import 'package:flutter/material.dart';

class AtividadeController extends ChangeNotifier {
  String _nomeUsuario = "usuário";

  //classe que vai armazenar todos os exercicios;
  List<Atividade> _atividades = [
    Atividade(nome: "Caminhada", dificuldade: "Fácil", tempoMinutos: 30),
    Atividade(nome: "Corrida", dificuldade: "Difícil", tempoMinutos: 45),
    Atividade(nome: "Alongamento", dificuldade: "Fácil", tempoMinutos: 15),
  ];

  //Getter
  String get nomeUsuario => _nomeUsuario;
  List<Atividade> get atividades => _atividades;

  // CRUD
  //Create
  void criarAtividade(String nome, String dificuldade, int tempoMinutos) {
    if (nome.trim().isEmpty ||
        dificuldade.trim().isEmpty ||
        tempoMinutos <= 0) {
      return;
    }

    _atividades.add(
      Atividade(
        nome: nome,
        dificuldade: dificuldade,
        tempoMinutos: tempoMinutos,
      ),
    );

    notifyListeners();
  }

  //UPDATE
  void atualizarAtividade(int index) {
    _atividades[index].concluida = !_atividades[index].concluida;
    notifyListeners();
  }

  //DELETE
  void deletarAtividade(int index) {
    _atividades.removeAt(index);
    notifyListeners();
  }

  //UPDATE do nome que aparece na home e dashboard
  void alterarNomeUsuario(String nome) {
    if (nome.trim().isEmpty) return;

    _nomeUsuario = nome.trim();
    notifyListeners();
  }

  //Voltar o aplicativo para o estado inicial
  void resetarDados() {
    _nomeUsuario = "usuário";
    _atividades = [
      Atividade(nome: "Caminhada", dificuldade: "Fácil", tempoMinutos: 30),
      Atividade(nome: "Corrida", dificuldade: "Difícil", tempoMinutos: 45),
      Atividade(nome: "Alongamento", dificuldade: "Fácil", tempoMinutos: 15),
    ];

    notifyListeners();
  }

  //Métodos para aparecer no Dashboard.
  int get totalAtividades => _atividades.length;

  int get totalAtividadesConcluidas =>
      _atividades.where((atividade) => atividade.concluida).length;

  int get totalAtividadesPendentes =>
      _atividades.where((atividade) => !atividade.concluida).length;

  int get tempoTotalTreino {
    int total = 0;

    for (var atividade in _atividades) {
      if (atividade.concluida) {
        total += atividade.tempoMinutos;
      }
    }

    return total;
  }

  String get tempoTotalFormatado {
    int horas = tempoTotalTreino ~/ 60;
    int minutos = tempoTotalTreino % 60;

    if (horas == 0) return "${minutos}min";
    if (minutos == 0) return "${horas}h";

    return "${horas}h${minutos.toString().padLeft(2, "0")}";
  }

  int porcentagemDificuldade(String dificuldade) {
    if (totalAtividades == 0) return 0;

    int totalDificuldade = _atividades
        .where((atividade) => atividade.dificuldade == dificuldade)
        .length;

    return ((totalDificuldade / totalAtividades) * 100).round();
  }
}