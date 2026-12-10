abstract class Pessoa {
  String _nome;

  Pessoa({required String nome}) : _nome = nome {
    if (nome.trim().isEmpty) {
      throw ArgumentError('O nome não pode ficar vazio.');
    }
  }

  String get nome => _nome;

  set nome(String valor) {
    if (valor.trim().isEmpty) {
      throw ArgumentError('O nome não pode ficar vazio.');
    }
    _nome = valor;
  }
}

mixin Ano {
  int _anoLetivo = DateTime.now().year;

  int get anoLetivo => _anoLetivo;

  set anoLetivo(int valor) {
    if (valor < 2000 || valor > DateTime.now().year + 5) {
      throw ArgumentError('Ano letivo inválido.');
    }

    _anoLetivo = valor;
  }
}

class Aluno extends Pessoa with Ano {
  String _matricula;
  double _nota1;
  double _nota2;

  Aluno({
    required super.nome,
    required String matricula,
    required double nota1,
    required double nota2,
    required int anoLetivo,
  }) : _matricula = '',
       _nota1 = 0.0,
       _nota2 = 0.0 {
    this.matricula = matricula;
    this.nota1 = nota1;
    this.nota2 = nota2;
    this.anoLetivo = anoLetivo;
  }

  String get matricula => _matricula;

  set matricula(String valor) {
    if (valor.trim().isEmpty || int.tryParse(valor) == null) {
      throw ArgumentError('Matrícula inválida.');
    }
    _matricula = valor;
  }

  double get nota1 => _nota1;
  double get nota2 => _nota2;

  set nota1(double valor) {
    if (valor < 0 || valor > 10) {
      throw ArgumentError('A nota deve estar entre 0 e 10.');
    }
    _nota1 = valor;
  }

  set nota2(double valor) {
    if (valor < 0 || valor > 10) {
      throw ArgumentError('A nota deve estar entre 0 e 10.');
    }
    _nota2 = valor;
  }

  double get media => (_nota1 + _nota2) / 2;

  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'matricula': matricula,
      'anoLetivo': anoLetivo,
      'nota1': nota1,
      'nota2': nota2,
    };
  }

  factory Aluno.fromMap(Map<String, dynamic> map) {
    return Aluno(
      nome: map['nome'],
      matricula: map['matricula'],
      anoLetivo: map['anoLetivo'],
      nota1: (map['nota1'] as num).toDouble(),
      nota2: (map['nota2'] as num).toDouble(),
    );
  }
}
