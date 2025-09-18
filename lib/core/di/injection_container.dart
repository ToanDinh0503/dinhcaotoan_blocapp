import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Data sources
import '../../data/datasources/auth_local_data_source.dart';
import '../../data/datasources/contacts_local_data_source.dart';

// Repositories
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/contacts_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/contacts_repository.dart';

// Use cases
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/logout_user.dart';
import '../../domain/usecases/get_contacts.dart';
import '../../domain/usecases/delete_contact.dart';

// BLoCs
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/contacts/contacts_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Auth
  // BLoC
  sl.registerFactory(() => AuthBloc(loginUser: sl(), logoutUser: sl()));

  // Use cases
  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => LogoutUser(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: sl()),
  );

  //! Features - Contacts
  // BLoC
  sl.registerFactory(
    () => ContactsBloc(getContacts: sl(), deleteContact: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetContacts(sl()));
  sl.registerLazySingleton(() => DeleteContact(sl()));

  // Repository
  sl.registerLazySingleton<ContactsRepository>(
    () => ContactsRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<ContactsLocalDataSource>(
    () => ContactsLocalDataSourceImpl(),
  );

  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
}
