class UserModel {
  final String uuid;
  final String firstName;
  final String lastName;
  final String pictureLarge;
  final int age;
  final String city;
  final String country;

  UserModel({
    required this.uuid,
    required this.firstName,
    required this.lastName,
    required this.pictureLarge,
    required this.age,
    required this.city,
    required this.country,
  });

  String get fullName => '$firstName $lastName';

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uuid: json['login']['uuid'] ?? '',
      firstName: json['name']['first'] ?? '',
      lastName: json['name']['last'] ?? '',
      pictureLarge: json['picture']['large'] ?? '',
      age: json['dob']['age'] ?? 0,
      city: json['location']['city'] ?? '',
      country: json['location']['country'] ?? '',
    );
  }
}
