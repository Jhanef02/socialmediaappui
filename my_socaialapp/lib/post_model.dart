// Add this enum
enum PostType { image, video }

class Post {
  final String username;
  final String userImageUrl;
  final String? postImageUrl; // Must be nullable
  final String? postVideoUrl; // Add this for video
  final String caption;
  final String timestamp;
  final PostType postType;   // Add this property

  Post({
    required this.username,
    required this.userImageUrl,
    required this.caption,
    required this.timestamp,
    required this.postType,   // Must be required
    this.postImageUrl,
    this.postVideoUrl,
  });
}