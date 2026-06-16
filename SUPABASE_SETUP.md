# Supabase Integration Guide

## Setup Selesai ✅

Supabase telah berhasil diintegrasikan ke project HobbyRent.

## 📁 Struktur File

```
lib/
├── config/
│   └── supabase_config.dart    # Konfigurasi Supabase
├── services/
│   └── supabase_service.dart   # Service untuk database operations
├── auth/
│   └── services/
│       └── auth_service.dart   # Authentication service
└── main.dart                    # Entry point dengan Supabase initialization
```

## 🔑 Credentials Supabase

**Project URL:** `https://hgfqshewsigbmjpugaur.supabase.co`
**Anonymous Key:** `sb_publishable_xDSNSljpKH4XKlArWkwLZg_O1j5QKbZ`

> ⚠️ **Security Note:** Simpan credentials di environment variables atau secrets manager untuk production.

## 📚 Database Tables yang Diperlukan

Buat tables berikut di Supabase:

### 1. **profiles** (User Profile)
```sql
CREATE TABLE profiles (
  id UUID PRIMARY KEY,
  email VARCHAR,
  full_name VARCHAR,
  avatar_url TEXT,
  phone VARCHAR,
  address TEXT,
  city VARCHAR,
  rating DECIMAL(3,2),
  created_at TIMESTAMP
);
```

### 2. **items** (Barang yang Disewakan)
```sql
CREATE TABLE items (
  id UUID PRIMARY KEY,
  owner_id UUID REFERENCES profiles(id),
  name VARCHAR,
  description TEXT,
  category VARCHAR,
  price_per_day DECIMAL(10,2),
  image_url TEXT,
  location VARCHAR,
  available_quantity INT,
  rating DECIMAL(3,2),
  created_at TIMESTAMP
);
```

### 3. **rentals** (Penyewaan)
```sql
CREATE TABLE rentals (
  id UUID PRIMARY KEY,
  item_id UUID REFERENCES items(id),
  renter_id UUID REFERENCES profiles(id),
  owner_id UUID REFERENCES profiles(id),
  start_date DATE,
  end_date DATE,
  total_price DECIMAL(10,2),
  status VARCHAR,
  created_at TIMESTAMP
);
```

### 4. **reviews** (Review & Rating)
```sql
CREATE TABLE reviews (
  id UUID PRIMARY KEY,
  item_id UUID REFERENCES items(id),
  renter_id UUID REFERENCES profiles(id),
  rating INT,
  comment TEXT,
  created_at TIMESTAMP
);
```

### 5. **messages** (Chat)
```sql
CREATE TABLE messages (
  id UUID PRIMARY KEY,
  sender_id UUID REFERENCES profiles(id),
  receiver_id UUID REFERENCES profiles(id),
  content TEXT,
  created_at TIMESTAMP
);
```

### 6. **favorites** (Wishlist)
```sql
CREATE TABLE favorites (
  id UUID PRIMARY KEY,
  user_id UUID REFERENCES profiles(id),
  item_id UUID REFERENCES items(id),
  created_at TIMESTAMP
);
```

## 🚀 Cara Menggunakan Supabase Service

### Get All Items
```dart
import 'package:kabete/services/supabase_service.dart';

final items = await SupabaseService.getAllItems();
```

### Get Items by Category
```dart
final items = await SupabaseService.getItemsByCategory('Fotografi');
```

### Search Items
```dart
final results = await SupabaseService.searchItems('Kamera');

// Dengan filter
final filtered = await SupabaseService.searchItemsWithFilters(
  query: 'Kamera',
  category: 'Fotografi',
  minPrice: 10000,
  maxPrice: 100000,
);
```

### Create Item
```dart
final success = await SupabaseService.createItem({
  'owner_id': userId,
  'name': 'Kamera Canon',
  'description': 'Kamera mirrorless...',
  'category': 'Fotografi',
  'price_per_day': 75000,
  'location': 'Jakarta',
  'available_quantity': 1,
});
```

### Get User Rentals
```dart
final rentals = await SupabaseService.getUserRentals(userId);
```

### Create Rental
```dart
final success = await SupabaseService.createRental({
  'item_id': itemId,
  'renter_id': renterId,
  'owner_id': ownerId,
  'start_date': '2024-01-15',
  'end_date': '2024-01-20',
  'total_price': 375000,
  'status': 'pending',
});
```

### Get Messages
```dart
final messages = await SupabaseService.getMessages(userId1, userId2);
```

### Send Message
```dart
final success = await SupabaseService.sendMessage({
  'sender_id': senderId,
  'receiver_id': receiverId,
  'content': 'Apakah masih tersedia?',
});
```

### Add to Favorites
```dart
final success = await SupabaseService.addToFavorites(userId, itemId);
```

## 🔐 Authentication

Authentication sekarang **terintegrasi penuh dengan Supabase Auth**. User bisa login/register melalui:
- Email/Password (sudah implemented)
- Social providers (Google, Facebook, dll - bisa ditambahkan)

### Update AuthService ✅

File `lib/auth/services/auth_service.dart` sudah diupdate untuk:

1. **Login** - Menggunakan `Supabase.auth.signInWithPassword()`
2. **Register** - Menggunakan `Supabase.auth.signUpWithPassword()` + membuat user profile di table `profiles`
3. **Logout** - Menggunakan `Supabase.auth.signOut()`
4. **Reset Password** - Menggunakan `Supabase.auth.resetPasswordForEmail()`
5. **Update Password** - Menggunakan `Supabase.auth.updateUser()`

### Supabase Auth Methods

Di `lib/services/supabase_service.dart` tersedia:

```dart
// Sign up
final response = await SupabaseService.signUp(email, password);

// Sign in
final response = await SupabaseService.signIn(email, password);

// Sign out
await SupabaseService.signOut();

// Get current user
final user = SupabaseService.getCurrentUser();

// Reset password
await SupabaseService.resetPasswordForEmail(email);

// Update password
await SupabaseService.updatePassword(newPassword);
```

### Authentication Flow

```
1. User Registrasi
   ↓
2. Email & password dikirim ke Supabase Auth
   ↓
3. User dibuat di Supabase Auth
   ↓
4. Profile user dibuat di table 'profiles'
   ↓
5. User bisa login dengan credentials tersebut
```

### User Profile Table (profiles)

Struktur yang sudah dibuat saat registrasi:

```sql
CREATE TABLE profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id),
  email VARCHAR,
  full_name VARCHAR,
  avatar_url TEXT,
  phone VARCHAR,
  address TEXT,
  city VARCHAR,
  rating DECIMAL(3,2),
  created_at TIMESTAMP
);
```

### Contoh Implementasi

## 📱 Real-time Subscriptions

Gunakan Supabase Real-time untuk fitur live:

```dart
// Subscribe ke perubahan items
SupabaseService.client
    .from('items')
    .on(RealtimeListenTypes.all, (payload) {
      print('Item updated: ${payload.newRecord}');
    })
    .subscribe();
```

## 🧪 Testing

Pastikan setup Supabase benar dengan:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: SupabaseConfig.supabaseUrl,
    anonKey: SupabaseConfig.supabaseAnonKey,
  );

  // Test connection
  final user = SupabaseService.getCurrentUser();
  print('Connected: ${user != null}');
  
  runApp(const MyApp());
}
```

## 📖 Dokumentasi Lengkap

- [Supabase Official Docs](https://supabase.com/docs)
- [Flutter Supabase](https://supabase.com/docs/reference/flutter/introduction)
- [Supabase Dashboard](https://app.supabase.com)

## ✨ Next Steps

1. ✅ **Setup table di Supabase Dashboard** - Buat tables sesuai schema
2. ✅ **Integrasikan Authentication dengan Supabase** - Login/Register/Logout sudah working
3. ⏳ Integrasikan items listing dengan data dari database
4. ⏳ Implementasi real-time features untuk chat
5. ⏳ Setup file storage untuk gambar barang
6. ⏳ Implementasi payment system
7. ⏳ Setup email notifications

---

**Project:** HobbyRent - Platform Marketplace Penyewaan Barang Hobi
**Status:** 🟢 Authentication Connected
