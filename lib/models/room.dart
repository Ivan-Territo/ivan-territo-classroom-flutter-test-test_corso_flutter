class Room {
  final int id;
  final String nomeStanza;
  final String tipologia;
  final double prezzoNotte;
  final int postiLetto;
  final List<String> servizi;
  final bool disponibile;
  final String urlImmagine;

  Room({
    required this.id,
    required this.nomeStanza,
    required this.tipologia,
    required this.prezzoNotte,
    required this.postiLetto,
    required this.servizi,
    required this.disponibile,
    required this.urlImmagine,
  });

  factory Room.fromJson(Map<String, dynamic> json) {
    return Room(
      id: json['id'] as int,
      nomeStanza: json['nome_stanza'] as String,
      tipologia: json['tipologia'] as String,
      prezzoNotte: (json['prezzo_notte'] as num).toDouble(),
      postiLetto: json['posti_letto'] as int,
      servizi: List<String>.from(json['servizi'] as List),
      disponibile: json['disponibile'] as bool,
      urlImmagine: json['url_immagine'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome_stanza': nomeStanza,
      'tipologia': tipologia,
      'prezzo_notte': prezzoNotte,
      'posti_letto': postiLetto,
      'servizi': servizi,
      'disponibile': disponibile,
      'url_immagine': urlImmagine,
    };
  }
}
