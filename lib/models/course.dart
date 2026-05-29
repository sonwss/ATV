class Course {
  String id;
  String nome;
  String sigla;
  int cargaHoraria;

  Course({
    required this.id,
    required this.nome,
    required this.sigla,
    required this.cargaHoraria,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'sigla': sigla,
      'cargaHoraria': cargaHoraria,
    };
  }

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      nome: json['nome'],
      sigla: json['sigla'],
      cargaHoraria: json['cargaHoraria'],
    );
  }
}