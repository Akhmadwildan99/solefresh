import 'package:flutter/foundation.dart';
import '../models/service_model.dart';
import '../models/order_model.dart';
import '../models/user_model.dart';

class HomeController extends ChangeNotifier {
  UserModel? _user;
  List<ServiceModel> _services = [];
  List<OrderModel> _recentOrders = [];
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  List<ServiceModel> get services => _services;
  List<OrderModel> get recentOrders => _recentOrders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(milliseconds: 800));

      _user = const UserModel(
        id: 'u1',
        name: 'User',
        email: 'user@example.com',
        avatarUrl: null,
      );

      _services = const [
        ServiceModel(
          id: 's1',
          name: 'Deep Clean',
          description: 'Full interior and exterior cleaning',
          price: 35.00,
          icon: 'clean',
          category: 'cleaning',
        ),
        ServiceModel(
          id: 's2',
          name: 'Repaint',
          description: 'Professional color restoration',
          price: 55.00,
          icon: 'paint',
          category: 'restoration',
        ),
        ServiceModel(
          id: 's3',
          name: 'Nano Protection',
          description: 'Water & stain protection coating',
          price: 20.00,
          icon: 'shield',
          category: 'protection',
        ),
        ServiceModel(
          id: 's4',
          name: 'Full Restoration',
          description: 'Complete shoe makeover',
          price: 89.00,
          icon: 'star',
          category: 'restoration',
        ),
      ];

      _recentOrders = [
        OrderModel(
          id: 'o1',
          orderNumber: 'SC-8291',
          shoeName: 'Nike Dunk Low',
          serviceName: 'Deep Clean',
          price: 35.00,
          status: OrderStatus.inCleaning,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=80&q=80',
        ),
        OrderModel(
          id: 'o2',
          orderNumber: 'SC-7104',
          shoeName: 'Jordan 1 Retro',
          serviceName: 'Full Restoration',
          price: 89.00,
          status: OrderStatus.delivered,
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          imageUrl: 'https://images.unsplash.com/photo-1600185365926-3a2ce3cdb9eb?w=80&q=80',
          pickupLocation: 'Downtown Hub',
        ),
      ];
    } catch (e) {
      _error = 'Failed to load data. Please try again.';
    }

    _isLoading = false;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
