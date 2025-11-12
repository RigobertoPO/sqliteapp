class Tarea {
  int? id;
  String titulo;
//Constructor
  Tarea({this.id, required this.titulo});
  //Convertir Mapa a objeto
  factory Tarea.fromMap(Map<String, dynamic> json) =>
      Tarea(id: json['id'], 
      titulo: json['titulo']
      );
      //convertir objeto a mapa
  Map<String, dynamic> toMap() => {
    'id': id, 'titulo': titulo
    };
}
