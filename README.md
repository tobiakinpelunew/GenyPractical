# Technical Notes

## Architecture Overview
This app follows a layered architecture with clear separation of concerns:

1. **Presentation Layer**: Screens and Widgets (UI components)
2. **Business Logic Layer**: Providers (State management)
3. **Data Layer**: Repositories, Services, Data Sources
4. **Domain Layer**: Models (Business entities)

## Key Design Decisions

### 1. State Management with Provider
- Chosen for its simplicity and good integration with Flutter
- Provides easy dependency injection and state management

### 2. Data Flow
- Provider → Repository → Service → Data Sources
- Easy to test and maintain

### 3. Error Handling
- Comprehensive error states with retry functionality
- Graceful fallback to cached data when the network fails

### 4. Offline Support
- Automatic cache using SharedPreferences on first successful load
- Cache serves as a fallback when the network is unavailable

### 5. Validation & Normalization
- Clean domain models with proper error handling
- Normalisation of messy API keys to clean property names

## Trade-offs

### 1. Local Storage
- Used SharedPreferences for simplicity
- Not ideal for large datasets (would use SQLite/Hive for production)

### 2. Error Handling
- Basic error types (could be more granular)
- Simple retry mechanism (could include exponential backoff)

### 3. Testing
- Limited test coverage in this implementation
- Would add unit tests for all layers in production

## Improvements with More Time

### 1. Database Upgrade
- Replace SharedPreferences with SQLite or Hive
- Advanced query capabilities

### 2. Advanced Error Handling
- Different error types (network, parsing, validation)
- Better error reporting using Crashlytics, etc

### 3. Testing
- Comprehensive unit test suite
- Widget tests for UI components

### 4. Performance
- Pagination for large datasets
- Image caching if images were included

### 5. Future Features
- Search and filtering
- Favourites/bookmarks
