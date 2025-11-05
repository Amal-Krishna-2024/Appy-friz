class UserFeedback {
  final String id;
  final String userId;
  final String message;
  final double rating;
  final String? orderReference;
  final DateTime timestamp;

  UserFeedback({
    required this.id,
    required this.userId,
    required this.message,
    required this.rating,
    this.orderReference,
    required this.timestamp,
  });
}