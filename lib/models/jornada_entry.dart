class JornadaEntry {
  final int? id;
  final String motorista;
  final String placa;
  final int kmIni;
  final int kmFim;
  final String observacoes;

  JornadaEntry({this.id, required this.motorista, required this.placa, required this.kmIni, required this.kmFim, this.observacoes = ''});

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'motorista': motorista,
        'placa': placa,
        'kmIni': kmIni,
        'kmFim': kmFim,
        'observacoes': observacoes,
      };

  factory JornadaEntry.fromMap(Map<String, dynamic> map) => JornadaEntry(
        id: map['id'] as int?,
        motorista: map['motorista'] as String,
        placa: map['placa'] as String,
        kmIni: map['kmIni'] as int,
        kmFim: map['kmFim'] as int,
        observacoes: map['observacoes'] as String? ?? '',
      );
}
