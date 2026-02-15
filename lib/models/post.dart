class Post {
  final String imagePath;
  final String caption;
  int likes;
  List<String> comments;
  List<String> commentProfilePics;// for the pfpsss
  final String communityClub; //cc places
  bool isFavorited; 

  Post({
    required this.imagePath,
    required this.caption,
    required this.communityClub,
    this.likes = 0,
    this.isFavorited = false, // Default not favorited
    List<String>? comments,
    List<String>? commentProfilePics,
  }) : comments = comments ?? [],
       commentProfilePics = commentProfilePics ?? [];
}
