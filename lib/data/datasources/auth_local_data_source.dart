import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/utils/constants.dart';
import '../models/user_model.dart';

abstract class AuthLocalDataSource {
  Future<UserModel?> getCachedUser();
  Future<void> cacheUser(UserModel user);
  Future<void> clearCachedUser();
  Future<bool> isLoggedIn();
  Future<void> setLoggedIn(bool isLoggedIn);
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<UserModel?> getCachedUser() async {
    final jsonString = sharedPreferences.getString(AppConstants.userStorageKey);
    if (jsonString != null) {
      return UserModel.fromJson(json.decode(jsonString));
    } else {
      return null;
    }
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    await sharedPreferences.setString(
      AppConstants.userStorageKey,
      json.encode(user.toJson()),
    );
  }

  @override
  Future<void> clearCachedUser() async {
    await sharedPreferences.remove(AppConstants.userStorageKey);
  }

  @override
  Future<bool> isLoggedIn() async {
    return sharedPreferences.getBool(AppConstants.loginStorageKey) ?? false;
  }

  @override
  Future<void> setLoggedIn(bool isLoggedIn) async {
    await sharedPreferences.setBool(AppConstants.loginStorageKey, isLoggedIn);
  }
}
