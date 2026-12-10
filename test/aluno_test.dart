import 'package:flutter_test/flutter_test.dart';
import 'package:app_uesb_academico/models/aluno.dart';

void main() {
  test('Deve rejeitar matrícula inválida', () {
    expect(
      () => Aluno(
        nome: 'Maria',
        matricula: '',
        anoLetivo: DateTime.now().year,
        nota1: 8.0,
        nota2: 6.0,
      ),
      throwsArgumentError,
    );
  });

  test('Deve rejeitar ano letivo inválido', () {
    expect(
      () => Aluno(
        nome: 'Maria',
        matricula: '1234',
        anoLetivo: 1999,
        nota1: 8.0,
        nota2: 6.0,
      ),
      throwsArgumentError,
    );
  });

  test('Deve criar aluno e calcular a média corretamente', () {
    final aluno = Aluno(
      nome: 'Maria',
      matricula: '1234',
      anoLetivo: DateTime.now().year,
      nota1: 8.0,
      nota2: 6.0,
    );

    expect(aluno.nome, 'Maria');
    expect(aluno.matricula, '1234');
    expect(aluno.media, 7.0);
  });

  test('Deve converter aluno para Map e reconstruir o objeto', () {
    final aluno = Aluno(
      nome: 'Maria',
      matricula: '1234',
      anoLetivo: DateTime.now().year,
      nota1: 8.0,
      nota2: 6.0,
    );

    final mapa = aluno.toMap();
    final alunoReconstruido = Aluno.fromMap(mapa);

    expect(alunoReconstruido.nome, 'Maria');
    expect(alunoReconstruido.media, 7.0);
  });
}
