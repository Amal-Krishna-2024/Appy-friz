import '../models/order.dart';
import '../models/cart_item.dart';

class OrderService {
  // Singleton pattern
  static final OrderService _instance = OrderService._internal();
  factory OrderService() => _instance;
  OrderService._internal();

  final List<Order> _orders = [];

  // Create a new order
  Future<String> createOrder({
    required String userId,
    required List<CartItem> items,
    required double total,
    required String deliveryAddress,
    required String paymentMethod,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    
    final orderId = DateTime.now().millisecondsSinceEpoch.toString();
    final order = Order(
      id: orderId,
      userId: userId,
      items: items,
      total: total,
      status: 'pending',
      orderDate: DateTime.now(),
      deliveryAddress: deliveryAddress,
      paymentMethod: paymentMethod,
    );

    _orders.add(order);
    return orderId;
  }

  // Get user's orders
  Stream<List<Order>> getUserOrders(String userId) async* {
    yield _orders.where((order) => order.userId == userId).toList();
  }

  // Update order status
  Future<void> updateOrderStatus(String orderId, String status) async {
    final orderIndex = _orders.indexWhere((order) => order.id == orderId);
    if (orderIndex != -1) {
      final order = _orders[orderIndex];
      _orders[orderIndex] = Order(
        id: order.id,
        userId: order.userId,
        items: order.items,
        total: order.total,
        status: status,
        orderDate: order.orderDate,
        deliveryAddress: order.deliveryAddress,
        paymentMethod: order.paymentMethod,
      );
    }
  }
}