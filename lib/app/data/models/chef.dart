class Chef {
  final String id;
  final String name;
  final String bio;
  final String imageUrl;
  final String specialty;
  final int experienceYears;
  final String email;
  final String phone;
  final List<String> achievements;

  Chef({
    required this.id,
    required this.name,
    required this.bio,
    required this.imageUrl,
    required this.specialty,
    required this.experienceYears,
    required this.email,
    required this.phone,
    required this.achievements,
  });

  factory Chef.fromJson(Map<String, dynamic> json) {
    return Chef(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      bio: json['bio'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      specialty: json['specialty'] ?? '',
      experienceYears: json['experienceYears'] ?? 0,
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      achievements: List<String>.from(json['achievements'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'bio': bio,
      'imageUrl': imageUrl,
      'specialty': specialty,
      'experienceYears': experienceYears,
      'email': email,
      'phone': phone,
      'achievements': achievements,
    };
  }
}
