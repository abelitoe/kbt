import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static SupabaseClient get _client => Supabase.instance.client;

  // Get Supabase client
  static SupabaseClient get client => _client;

  // ==================== Authentication Methods ====================

  /// Sign up with email and password
  static Future<AuthResponse> signUp(String email, String password) async {
    return await _client.auth.signUp(email: email, password: password);
  }

  /// Sign in with email and password
  static Future<AuthResponse> signIn(String email, String password) async {
    return await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// Sign out
  static Future<void> signOut() async {
    await _client.auth.signOut();
  }

  /// Get current user
  static User? getCurrentUser() {
    return _client.auth.currentUser;
  }

  /// Reset password for email
  static Future<void> resetPasswordForEmail(String email) async {
    await _client.auth.resetPasswordForEmail(email);
  }

  /// Update user password
  static Future<UserResponse> updatePassword(String newPassword) async {
    return await _client.auth.updateUser(UserAttributes(password: newPassword));
  }

  // ==================== User Methods ====================

  /// Get user profile by ID
  static Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    try {
      final response = await _client
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();
      return response;
    } catch (e) {
      print('Error getting user profile: $e');
      return null;
    }
  }

  /// Update user profile
  static Future<bool> updateUserProfile(
    String userId,
    Map<String, dynamic> data,
  ) async {
    try {
      await _client.from('profiles').update(data).eq('id', userId);
      return true;
    } catch (e) {
      print('Error updating user profile: $e');
      return false;
    }
  }

  // ==================== Items Methods ====================

  /// Get all items (untuk market)
  static Future<List<Map<String, dynamic>>> getAllItems() async {
    try {
      final response = await _client.from('items').select();
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting items: $e');
      return [];
    }
  }

  /// Get items by category
  static Future<List<Map<String, dynamic>>> getItemsByCategory(
    String category,
  ) async {
    try {
      final response = await _client
          .from('items')
          .select()
          .eq('category', category);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting items by category: $e');
      return [];
    }
  }

  /// Get items by user ID (barang yang disewakan)
  static Future<List<Map<String, dynamic>>> getUserItems(String userId) async {
    try {
      final response = await _client
          .from('items')
          .select()
          .eq('owner_id', userId);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting user items: $e');
      return [];
    }
  }

  /// Create new item
  static Future<bool> createItem(Map<String, dynamic> itemData) async {
    try {
      await _client.from('items').insert(itemData);
      return true;
    } catch (e) {
      print('Error creating item: $e');
      return false;
    }
  }

  /// Update item
  static Future<bool> updateItem(
    String itemId,
    Map<String, dynamic> data,
  ) async {
    try {
      await _client.from('items').update(data).eq('id', itemId);
      return true;
    } catch (e) {
      print('Error updating item: $e');
      return false;
    }
  }

  /// Delete item
  static Future<bool> deleteItem(String itemId) async {
    try {
      await _client.from('items').delete().eq('id', itemId);
      return true;
    } catch (e) {
      print('Error deleting item: $e');
      return false;
    }
  }

  // ==================== Rental Methods ====================

  /// Get user rentals (sedang menyewa)
  static Future<List<Map<String, dynamic>>> getUserRentals(
    String userId,
  ) async {
    try {
      final response = await _client
          .from('rentals')
          .select()
          .eq('renter_id', userId);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting user rentals: $e');
      return [];
    }
  }

  /// Get rental history
  static Future<List<Map<String, dynamic>>> getRentalHistory(
    String userId,
  ) async {
    try {
      final response = await _client
          .from('rentals')
          .select()
          .eq('renter_id', userId)
          .lt('end_date', DateTime.now().toIso8601String());
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting rental history: $e');
      return [];
    }
  }

  /// Create rental
  static Future<bool> createRental(Map<String, dynamic> rentalData) async {
    try {
      await _client.from('rentals').insert(rentalData);
      return true;
    } catch (e) {
      print('Error creating rental: $e');
      return false;
    }
  }

  /// Update rental status
  static Future<bool> updateRentalStatus(String rentalId, String status) async {
    try {
      await _client
          .from('rentals')
          .update({'status': status})
          .eq('id', rentalId);
      return true;
    } catch (e) {
      print('Error updating rental status: $e');
      return false;
    }
  }

  // ==================== Review Methods ====================

  /// Get reviews for an item
  static Future<List<Map<String, dynamic>>> getItemReviews(
    String itemId,
  ) async {
    try {
      final response = await _client
          .from('reviews')
          .select()
          .eq('item_id', itemId);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting reviews: $e');
      return [];
    }
  }

  /// Create review
  static Future<bool> createReview(Map<String, dynamic> reviewData) async {
    try {
      await _client.from('reviews').insert(reviewData);
      return true;
    } catch (e) {
      print('Error creating review: $e');
      return false;
    }
  }

  // ==================== Search & Filter ====================

  /// Search items by name
  static Future<List<Map<String, dynamic>>> searchItems(String query) async {
    try {
      final response = await _client
          .from('items')
          .select()
          .ilike('name', '%$query%');
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error searching items: $e');
      return [];
    }
  }

  /// Search items with filters
  static Future<List<Map<String, dynamic>>> searchItemsWithFilters({
    String? query,
    String? category,
    int? minPrice,
    int? maxPrice,
    String? location,
  }) async {
    try {
      var q = _client.from('items').select();

      if (query != null && query.isNotEmpty) {
        q = q.ilike('name', '%$query%');
      }

      if (category != null && category.isNotEmpty) {
        q = q.eq('category', category);
      }

      if (minPrice != null) {
        q = q.gte('price_per_day', minPrice);
      }

      if (maxPrice != null) {
        q = q.lte('price_per_day', maxPrice);
      }

      if (location != null && location.isNotEmpty) {
        q = q.ilike('location', '%$location%');
      }

      final response = await q;
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error searching with filters: $e');
      return [];
    }
  }

  // ==================== Messages Methods ====================

  /// Get messages between two users
  static Future<List<Map<String, dynamic>>> getMessages(
    String userId1,
    String userId2,
  ) async {
    try {
      final response = await _client
          .from('messages')
          .select()
          .or(
            '(sender_id.eq.$userId1,receiver_id.eq.$userId2),(sender_id.eq.$userId2,receiver_id.eq.$userId1)',
          )
          .order('created_at', ascending: true);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting messages: $e');
      return [];
    }
  }

  /// Send message
  static Future<bool> sendMessage(Map<String, dynamic> messageData) async {
    try {
      await _client.from('messages').insert(messageData);
      return true;
    } catch (e) {
      print('Error sending message: $e');
      return false;
    }
  }

  // ==================== Favorites Methods ====================

  /// Get user favorites
  static Future<List<Map<String, dynamic>>> getUserFavorites(
    String userId,
  ) async {
    try {
      final response = await _client
          .from('favorites')
          .select()
          .eq('user_id', userId);
      return List<Map<String, dynamic>>.from(response);
    } catch (e) {
      print('Error getting favorites: $e');
      return [];
    }
  }

  /// Add to favorites
  static Future<bool> addToFavorites(String userId, String itemId) async {
    try {
      await _client.from('favorites').insert({
        'user_id': userId,
        'item_id': itemId,
      });
      return true;
    } catch (e) {
      print('Error adding to favorites: $e');
      return false;
    }
  }

  /// Remove from favorites
  static Future<bool> removeFromFavorites(String userId, String itemId) async {
    try {
      await _client
          .from('favorites')
          .delete()
          .eq('user_id', userId)
          .eq('item_id', itemId);
      return true;
    } catch (e) {
      print('Error removing from favorites: $e');
      return false;
    }
  }
}
