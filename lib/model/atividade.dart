class Atividade {
  String nome;
  String dificuldade;
  int tempoMinutos;
  bool concluida;

  //required = obrigatório, e isso aí é o construtor
  Atividade({
    required this.nome,
    required this.dificuldade,
    required this.tempoMinutos,
    this.concluida = false,
  });
}