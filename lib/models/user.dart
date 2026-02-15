class User {
  String email;
  String password;
  String name;
  String address;
  String profilePic;
  String communityClub;




  User({
    required this.email,
    required this.password,
    required this.name,
    required this.address,
    this.profilePic = 'images/user.png',
    this.communityClub = 'Sunrise Heights CC', // Default CC
  });

  User copyWith({
    String? email,
    String? password,
    String? name,
    String? address,
    String? profilePic,
    String? communityClub,
  }) {
    return User(
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      address: address ?? this.address,
      profilePic: profilePic ?? this.profilePic,
      communityClub: communityClub ?? this.communityClub,
    );
  }
}
