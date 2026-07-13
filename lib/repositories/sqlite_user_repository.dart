import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user.dart';
import 'user_repository.dart';
import 'in_memory_user_repository.dart';

class SqliteUserRepository implements UserRepository {
  Database? _db;
  bool _useFallback = false;
  late final InMemoryUserRepository _fallbackRepo = InMemoryUserRepository();

  Future<Database?> _getDb() async {
    if (_useFallback) return null;
    if (_db != null) return _db;

    try {
      final dbPath = await getDatabasesPath();
      final pathString = join(dbPath, 'users_db.db');

      _db = await openDatabase(
        pathString,
        version: 1,
        onCreate: (Database db, int version) async {
          await db.execute('''
            CREATE TABLE users (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              fullName TEXT NOT NULL,
              email TEXT NOT NULL,
              avatar TEXT NOT NULL
            )
          ''');

          await db.insert('users', {
            'fullName': 'Nguyễn Văn A',
            'email': 'a@gmail.com',
            'avatar': 'assets/default_avatar.jpg',
          });
          await db.insert('users', {
            'fullName': 'Trần Thị B',
            'email': 'b@gmail.com',
            'avatar': 'assets/default_avatar.jpg',
          });
        },
      );
      return _db;
    } catch (e) {
      _useFallback = true;
      return null;
    }
  }

  @override
  Future<List<UserModel>> getUsers() async {
    final db = await _getDb();
    if (db == null) {
      return _fallbackRepo.getUsers();
    }
    final List<Map<String, dynamic>> maps = await db.query('users');
    return List.generate(maps.length, (i) {
      return UserModel.fromMap(maps[i]);
    });
  }

  @override
  Future<void> addUser(UserModel user) async {
    final db = await _getDb();
    if (db == null) {
      return _fallbackRepo.addUser(user);
    }
    await db.insert(
      'users',
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> updateUser(UserModel user) async {
    final db = await _getDb();
    if (db == null) {
      return _fallbackRepo.updateUser(user);
    }
    await db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  @override
  Future<void> deleteUser(int id) async {
    final db = await _getDb();
    if (db == null) {
      return _fallbackRepo.deleteUser(id);
    }
    await db.delete(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
