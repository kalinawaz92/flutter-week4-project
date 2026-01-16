class Users {
  final String name;
  final String email;
  final String image;

  Users({
    required this.name,
    required this.email,
    required this.image,
  });

  factory Users.fromJson(Map<String, dynamic> json) {
    return Users(
      name: '${json['name']['first']} ${json['name']['last']}',
      email: json['email'] ?? '',
      image: json['picture']?['large'] ?? '',
    );
  }
}
