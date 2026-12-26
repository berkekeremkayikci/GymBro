class Athlete {
  final String id;
  final String name;
  final int age;
  final String level; // Başlangıç, Orta, İleri
  final String goal; // Hipertrofi, Güç / Powerlifting, Kilo Verme, Genel Fitness
  final String preferredTime; // Sabah, Öğle, Akşam
  final String gymName;
  final String district;
  final String bio;
  final String avatarInitials;
  final int avatarColorValue;
  final bool isOnline;
  final String favoriteSplit;

  const Athlete({
    required this.id,
    required this.name,
    required this.age,
    required this.level,
    required this.goal,
    required this.preferredTime,
    required this.gymName,
    required this.district,
    required this.bio,
    required this.avatarInitials,
    required this.avatarColorValue,
    required this.isOnline,
    required this.favoriteSplit,
  });

  Athlete copyWith({
    String? name,
    int? age,
    String? level,
    String? goal,
    String? preferredTime,
    String? gymName,
    String? district,
    String? bio,
    String? favoriteSplit,
  }) {
    return Athlete(
      id: id,
      name: name ?? this.name,
      age: age ?? this.age,
      level: level ?? this.level,
      goal: goal ?? this.goal,
      preferredTime: preferredTime ?? this.preferredTime,
      gymName: gymName ?? this.gymName,
      district: district ?? this.district,
      bio: bio ?? this.bio,
      avatarInitials: avatarInitials,
      avatarColorValue: avatarColorValue,
      isOnline: isOnline,
      favoriteSplit: favoriteSplit ?? this.favoriteSplit,
    );
  }
}
