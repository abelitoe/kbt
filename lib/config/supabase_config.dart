/// Supabase Configuration
///
/// Keep credentials secure and never commit to version control.
/// Use environment variables in production.

class SupabaseConfig {
  // Supabase Project URL
  static const String supabaseUrl = 'https://hgfqshewsigbmjpugaur.supabase.co';

  // Supabase Anonymous Key
  static const String supabaseAnonKey =
      'sb_publishable_xDSNSljpKH4XKlArWkwLZg_O1j5QKbZ';

  // Supabase Tables
  static const String usersTable = 'profiles';
  static const String itemsTable = 'items';
  static const String rentalsTable = 'rentals';
  static const String reviewsTable = 'reviews';
  static const String messagesTable = 'messages';
  static const String favoritesTable = 'favorites';

  // Categories
  static const List<String> categories = [
    'Fotografi',
    'Camping',
    'Memancing',
    'Musik',
    'Olahraga',
    'Elektronik',
    'Perlengkapan Rumah',
    'Lainnya',
  ];
}
