// Catálogo de biblioteca com livros físicos e digitais.

// ===================== Questão 1 =====================

/// Classe abstrata com o que todo livro tem em comum.
abstract class Livro {
  final String codigo; // fixo após a criação
  String _titulo; // alterado apenas pelo setter encapsulado
  String? autor; // opcional

  Livro(this.codigo, String titulo, {this.autor}) : _titulo = titulo.trim();

  String get titulo => _titulo;

  /// Remove espaços das extremidades e mantém o título anterior
  /// quando o novo estiver em branco.
  set titulo(String novoTitulo) {
    final limpo = novoTitulo.trim();
    if (limpo.isNotEmpty) {
      _titulo = limpo;
    }
  }

  String get nomeAutor => autor ?? 'Autor desconhecido';

  /// Cada tipo de livro completa a descrição com seus próprios dados.
  String get descricao;
}

class LivroFisico extends Livro implements Emprestavel {
  final int paginas; // fixo após a criação
  bool _disponivel = true; // todo livro físico começa disponível

  LivroFisico(super.codigo, super.titulo, this.paginas, {super.autor});

  @override
  String get descricao =>
      '[Físico] Código: $codigo | Título: $titulo | Autor: $nomeAutor | '
      'Páginas: $paginas | ${disponivel ? 'Disponível' : 'Emprestado'}';

  @override
  bool get disponivel => _disponivel;

  @override
  bool emprestar() {
    if (!_disponivel) return false; // recusa: já está emprestado
    _disponivel = false;
    return true;
  }

  @override
  void devolver() {
    _disponivel = true; // se já estava disponível, o estado se mantém
  }
}

class LivroDigital extends Livro {
  final double tamanhoMB; // fixo após a criação

  LivroDigital(super.codigo, super.titulo, this.tamanhoMB, {super.autor});

  @override
  String get descricao =>
      '[Digital] Código: $codigo | Título: $titulo | Autor: $nomeAutor | '
      'Tamanho: ${tamanhoMB.toStringAsFixed(1)} MB';
}

/// Extensão que gera a referência no formato "Título - Autor".
extension ReferenciaLivro on Livro {
  String get referencia => '$titulo - $nomeAutor';
}

// ===================== Questão 2 =====================

/// Interface para consultar disponibilidade, emprestar e devolver.
abstract interface class Emprestavel {
  bool get disponivel;
  bool emprestar();
  void devolver();
}

void main() {
  // Coleção única com livros dos dois tipos, incluindo um sem autor.
  final List<Livro> catalogo = [
    LivroFisico('F001', 'Dom Casmurro', 256, autor: 'Machado de Assis'),
    LivroDigital('D001', 'Clean Code', 4.7, autor: 'Robert C. Martin'),
    LivroFisico('F002', 'Contos Populares', 180), // sem autor
    LivroDigital('D002', 'Manual do Estudante', 1.2), // sem autor
  ];

  print('=== Descrições ===');
  for (final livro in catalogo) {
    print(livro.descricao);
  }

  print('\n=== Referências ===');
  for (final livro in catalogo) {
    print(livro.referencia);
  }

  print('\n=== Alteração do título ===');
  final livro = catalogo[1];
  print('Título atual: "${livro.titulo}"');
  livro.titulo = '   Código Limpo   ';
  print('Após entrada válida ("   Código Limpo   "): "${livro.titulo}"');
  livro.titulo = '     ';
  print('Após entrada em branco ("     "): "${livro.titulo}"');

  print('\n=== Empréstimos ===');
  final fisico = catalogo.whereType<LivroFisico>().first;
  print('${fisico.referencia} disponível? ${fisico.disponivel}');
  print('1ª tentativa de empréstimo: '
      '${fisico.emprestar() ? 'aceito' : 'recusado'}');
  print('Disponível? ${fisico.disponivel}');
  print('2ª tentativa de empréstimo: '
      '${fisico.emprestar() ? 'aceito' : 'recusado'}');
  fisico.devolver();
  print('Após a devolução, disponível? ${fisico.disponivel}');
  fisico.devolver();
  print('Devolvendo de novo um livro já disponível, disponível? '
      '${fisico.disponivel}');

  print('\n=== Quais livros podem ser emprestados ===');
  for (final l in catalogo) {
    print('${l.referencia}: ${l is Emprestavel ? 'sim' : 'não (digital)'}');
  }
}
