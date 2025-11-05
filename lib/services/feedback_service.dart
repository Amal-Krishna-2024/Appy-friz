import '../models/feedback.dart';

class FeedbackService {
  static final FeedbackService _instance = FeedbackService._internal();
  factory FeedbackService() => _instance;
  FeedbackService._internal();

  final List<UserFeedback> _feedbacks = [];

  Future<void> submitFeedback({
    required String userId,
    required String message,
    required double rating,
    String? orderReference,
  }) async {
    final feedback = UserFeedback(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      message: message,
      rating: rating,
      orderReference: orderReference,
      timestamp: DateTime.now(),
    );
    _feedbacks.add(feedback);
  }

  Stream<List<UserFeedback>> getUserFeedbacks(String userId) async* {
    yield _feedbacks.where((feedback) => feedback.userId == userId).toList();
  }

  Stream<List<UserFeedback>> getAllFeedbacks() async* {
    yield _feedbacks;
  }
}