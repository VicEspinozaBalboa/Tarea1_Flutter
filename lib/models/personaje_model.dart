class PersonajeModel {
  final int id;
  final String name;
  final String ki;
  final String maxki;
  final String race;
  final String gender;
  final String description;
  final String image;
  final String affiliation;

  new({
    required this.id,
    required this.name,
    required this.ki,
    required this.maxki,
    required this.race,
    required this.gender,
    required this.description,
    required this.image,
    required this.affiliation,
  });

  factory PersonajeModel.fromJson(Map<String, dynamic> json){
    return PersonajeModel (
      id: (json['id'] as num).toInt(), 
      name:  json['name']??'', 
      ki:  json['ki']??'', 
      maxki:  json['maxki']??'', 
      race:  json['race']??'', 
      gender:  json['gender']??'', 
      description:  json['description']??'', 
      image:  json['image']??'', 
      affiliation:  json['affiliation']??''
    );
  }

  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'name': name, 
      'ki':  ki,
      'maxki':  maxki, 
      'race':  race, 
      'gender':  gender, 
      'description': description, 
      'image': image, 
      'affiliation': affiliation
    };
  }
}
