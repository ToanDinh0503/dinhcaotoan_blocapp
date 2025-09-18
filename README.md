# 📱 BLoC Contact App

A Flutter application demonstrating **Clean Architecture** with **BLoC pattern** and **Reactive Programming** principles. This app features a login system and contact management functionality.

## ✨ Features

- 🔐 **Authentication**: Login with email and password
- 👥 **Contact Management**: View and delete contacts
- 🎨 **Modern UI**: Clean, responsive design with Material 3
- 🏗️ **Clean Architecture**: Separation of concerns across layers
- 🔄 **Reactive Programming**: BLoC pattern for state management
- 📱 **Cross-Platform**: Works on iOS, Android, Web, and Desktop

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.8.1 or later)
- Dart SDK
- IDE (VS Code, Android Studio, or IntelliJ)

### Installation

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd dinhcaotoan_blocapp
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 🔑 Demo Credentials

Use these credentials to login:

- **Email**: `user@example.com`
- **Password**: `password123`

## 📁 Project Structure

```
lib/
├── core/                    # Core utilities and shared components
│   ├── di/                  # Dependency Injection
│   ├── error/               # Error handling
│   ├── usecases/            # Base UseCase interface
│   └── utils/               # Constants and utilities
├── data/                    # Data layer (Frameworks & Drivers)
│   ├── datasources/         # Data sources (local/remote)
│   ├── models/              # Data models
│   └── repositories/        # Repository implementations
├── domain/                  # Domain layer (Business Logic)
│   ├── entities/            # Business entities
│   ├── repositories/        # Repository contracts
│   └── usecases/            # Use cases
└── presentation/            # Presentation layer (UI)
    ├── bloc/                # BLoC state management
    ├── pages/               # Screen widgets
    └── widgets/             # Reusable UI components
```

## 🏗️ Architecture Overview

This app implements **Clean Architecture** with three main layers:

### 1. **Domain Layer** (Business Logic)

- **Entities**: Core business objects (`User`, `Contact`)
- **Use Cases**: Application-specific business rules (`LoginUser`, `GetContacts`, `DeleteContact`)
- **Repository Contracts**: Interfaces defining data access patterns

### 2. **Data Layer** (Frameworks & Drivers)

- **Data Sources**: Handle data from different sources (local storage, API)
- **Models**: Data representations with JSON serialization
- **Repository Implementations**: Concrete implementations of domain contracts

### 3. **Presentation Layer** (Interface Adapters)

- **BLoCs**: Manage UI state and business logic communication
- **Pages**: Screen widgets that compose the UI
- **Widgets**: Reusable UI components

## 🔄 BLoC Pattern & Reactive Programming

### Key Concepts:

1. **Events**: User actions or system events

   ```dart
   class AuthLoginRequested extends AuthEvent {
     final String email, password;
   }
   ```

2. **States**: Different UI states

   ```dart
   class AuthAuthenticated extends AuthState {
     final User user;
   }
   ```

3. **BLoC**: Business Logic Component that transforms events into states

   ```dart
   class AuthBloc extends Bloc<AuthEvent, AuthState> {
     // Handles business logic
   }
   ```

4. **Reactive UI**: UI automatically reacts to state changes
   ```dart
   BlocBuilder<AuthBloc, AuthState>(
     builder: (context, state) {
       if (state is AuthLoading) return LoadingWidget();
       if (state is AuthAuthenticated) return HomeScreen();
       return LoginScreen();
     },
   )
   ```

## 🎯 Clean Architecture Benefits

- ✅ **Testable**: Easy to unit test business logic
- ✅ **Maintainable**: Clear separation of concerns
- ✅ **Scalable**: Easy to add new features
- ✅ **Independent**: UI can change without affecting business logic
- ✅ **Flexible**: Easy to swap data sources or external frameworks

## 📋 Features Walkthrough

### Authentication Flow:

1. User enters credentials on login screen
2. `AuthLoginRequested` event is dispatched to `AuthBloc`
3. `AuthBloc` uses `LoginUser` use case to validate credentials
4. Use case calls `AuthRepository` to check credentials
5. Repository validates against mock data
6. Success/failure result flows back through the layers
7. UI updates based on the new authentication state

### Contact Management:

1. `ContactsLoadRequested` event triggers data loading
2. `GetContacts` use case fetches data from repository
3. Repository retrieves contacts from local data source
4. `ContactsBloc` emits `ContactsLoaded` state
5. UI displays contacts in a reactive list
6. Delete functionality works through similar flow

## 🛠️ Dependencies

- **flutter_bloc**: State management with BLoC pattern
- **equatable**: Value equality for objects
- **dartz**: Functional programming (Either type)
- **get_it**: Dependency injection
- **shared_preferences**: Local data persistence

## 📚 Learning Resources

### Clean Architecture:

- [Clean Architecture by Robert C. Martin](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [Flutter Clean Architecture](https://resocoder.com/2019/08/27/flutter-tdd-clean-architecture-course-1-explanation-project-structure/)

### BLoC Pattern:

- [Official BLoC Documentation](https://bloclibrary.dev/)
- [Flutter BLoC Tutorial](https://www.raywenderlich.com/4074597-getting-started-with-the-bloc-pattern)

### Reactive Programming:

- [Reactive Programming Guide](https://gist.github.com/staltz/868e7e9bc2a7b8c1f754)
- [Dart Streams](https://dart.dev/tutorials/language/streams)

## 🤔 MVVM vs BLoC with Clean Architecture

Both **MVVM** and **BLoC** patterns can be successfully integrated with Clean Architecture:

### BLoC + Clean Architecture (Current Implementation):

```
UI ←→ BLoC ←→ Use Cases ←→ Repository ←→ Data Sources
```

### MVVM + Clean Architecture:

```
UI ←→ ViewModel ←→ Use Cases ←→ Repository ←→ Data Sources
```

**Key Differences:**

- **BLoC**: Uses streams and events for reactive programming
- **MVVM**: Uses observables and data binding
- **Both**: Can implement Clean Architecture principles effectively

## 🧪 Testing

The architecture makes testing straightforward:

- **Unit Tests**: Test use cases and business logic
- **Widget Tests**: Test UI components
- **Integration Tests**: Test complete user flows

## 🔮 Future Enhancements

- [ ] Add contact creation and editing
- [ ] Implement search functionality
- [ ] Add user profile management
- [ ] Integrate with real API
- [ ] Add offline synchronization
- [ ] Implement push notifications

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

**Built with ❤️ using Flutter and Clean Architecture principles**
