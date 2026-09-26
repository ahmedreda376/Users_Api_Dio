class UsersModel {
  final int id;
  final String title;
  final String description;

  UsersModel({
    required this.id,
    required this.title,
    required this.description,
  });

  factory UsersModel.fromJson(Map<String, dynamic> users) {
    return UsersModel(
      id: users['id'],
      title: users['title'],
      description: users['description'],
    );
  }
}
