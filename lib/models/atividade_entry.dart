class AtividadeEntry {
  final int? id;
  final int? jornadaId;
  final String nome;
  final String inicio;
  final String fim;

  AtividadeEntry({this.id, this.jornadaId, required this.nome, required this.inicio, required this.fim});

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'jornada_id': jornadaId,
        'nome': nome,
        'inicio': inicio,
        'fim': fim,
      };

  factory AtividadeEntry.fromMap(Map<String, dynamic> map) => AtividadeEntry(
        id: map['id'] as int?,
        jornadaId: map['jornada_id'] as int?,
        nome: map['nome'] as String,
        inicio: map['inicio'] as String,
        fim: map['fim'] as String,
      );
}
