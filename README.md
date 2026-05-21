# Weather App 🌤️

A beautiful and responsive Flutter weather application that provides real-time weather information for any location with an intuitive user interface and dynamic theming based on time of day.

---

## 📋 Table of Contents

- [Features](#-features)
- [Project Structure](#-project-structure)
- [Tech Stack](#-tech-stack)
- [Dependencies](#-dependencies)
- [Installation & Setup](#-installation--setup)
- [Project Architecture](#-project-architecture)
- [Folder Structure](#-folder-structure-explained)
- [Usage](#-usage)
- [API Configuration](#-api-configuration)

---

## ✨ Features

- **Real-time Weather Data**: Fetches current weather information using WeatherAPI
- **7-Day Forecast**: Displays weather forecast for the next 7 days
- **Location Search**: Search weather for any city worldwide
- **Dynamic Theme**: UI changes based on time of day (morning, afternoon, evening, night)
- **Responsive Design**: Optimized for multiple screen sizes using ScreenUtil
- **Cached Images**: Efficient image loading and caching
- **Loading States**: Smooth loading indicators with Lottie animations
- **Responsive UI**: Fully responsive interface using Google Fonts
- **State Management**: Centralized state management using Provider pattern

---

## 📦 Project Structure

```
weather_app/
├── android/                    # Android native code and configurations
│   ├── app/                    # App-level Android files
│   │   └── src/               # Android source files
│   ├── gradle/                # Gradle wrapper files
│   └── settings.gradle.kts    # Android project settings
├── ios/                        # iOS native code and configurations
│   ├── Runner/                # iOS app configuration
│   │   ├── AppDelegate.swift  # App entry point
│   │   ├── GeneratedPluginRegistrant.*  # Plugin registry
│   │   └── Assets.xcassets/   # iOS assets
│   └── Runner.xcworkspace/    # Xcode workspace
├── linux/                      # Linux platform implementation
├── macos/                      # macOS platform implementation
├── windows/                    # Windows platform implementation
├── web/                        # Web platform implementation
├── build/                      # Generated build output (not tracked)
├── lib/                        # Main Flutter application code
│   ├── main.dart              # App entry point and configuration
│   ├── Screen/                # UI screens and pages
│   │   ├── homepage.dart      # Main weather display screen
│   │   └── searchscreen.dart  # City search screen
│   ├── api/                   # API integration
│   │   └── apiservice.dart    # WeatherAPI service client
│   └── providers/             # State management providers
│       └── weatherprovider.dart  # Weather data provider
├── images/                     # Image assets
│   ├── img1.jpg               # Day background image
│   ├── img5.jpg               # Sunset background image
│   ├── night.jpg              # Night background image
│   └── loading.json           # Lottie animation file
├── test/                       # Unit and widget tests
│   └── widget_test.dart       # Widget testing examples
├── pubspec.yaml               # Flutter project dependencies
├── analysis_options.yaml      # Dart analysis configuration
├── devtools_options.yaml      # DevTools configuration
└── weather_app.iml            # IntelliJ IDEA project file
```

---

## 🛠️ Tech Stack

| Technology | Version | Purpose |
|------------|---------|---------|
| Flutter | Latest | Cross-platform UI framework |
| Dart | 3.11.0+ | Programming language |
| Provider | 6.1.5+ | State management |
| HTTP | 1.6.0+ | API requests |
| WeatherAPI | Latest | Weather data provider |
| ScreenUtil | 5.9.3+ | Responsive design |
| Google Fonts | 8.0.2+ | Typography |
| Lottie | 3.3.2+ | Animations |
| Cached Network Image | 3.4.1+ | Image caching |

---

## 📚 Dependencies

### Core Dependencies
```yaml
flutter:                      # Flutter SDK
cupertino_icons: ^1.0.8       # iOS-style icons
google_fonts: ^8.0.2          # Custom fonts from Google Fonts
lottie: ^3.3.2                # JSON animations
http: ^1.6.0                  # HTTP client for API calls
provider: ^6.1.5+1            # State management solution
flutter_screenutil: ^5.9.3    # Responsive design utility
cached_network_image: ^3.4.1  # Image caching and loading
```

### Dev Dependencies
```yaml
flutter_test:                 # Flutter testing framework
flutter_lints:                # Linting recommendations
```

---

## 🚀 Installation & Setup

### Prerequisites
- Flutter SDK (3.11.0 or higher)
- Dart SDK (included with Flutter)
- Android Studio / Xcode (for mobile development)
- Git

### Steps

1. **Clone the Repository**
   ```bash
   git clone https://github.com/Ritamnandy/Weatherapp.git
   cd weather_app
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the App**
   ```bash
   flutter run
   ```

4. **Build for Release**
   ```bash
   # Android
   flutter build apk --release
   
   # iOS
   flutter build ios --release
   ```

---

## 🏗️ Project Architecture

### Architecture Pattern: MVC + Provider

```
┌─────────────────────────────────────────┐
│          UI Layer (Screens)             │
│     - homepage.dart                     │
│     - searchscreen.dart                 │
└──────────────┬──────────────────────────┘
               │ (uses)
┌──────────────▼──────────────────────────┐
│      State Management (Provider)        │
│     - weatherprovider.dart              │
│     - Manages app state & logic         │
└──────────────┬──────────────────────────┘
               │ (calls)
┌──────────────▼──────────────────────────┐
│      API Service Layer                  │
│     - apiservice.dart                   │
│     - Handles HTTP requests             │
└──────────────┬──────────────────────────┘
               │ (requests data from)
┌──────────────▼──────────────────────────┐
│      External API                       │
│     - WeatherAPI.com                    │
└─────────────────────────────────────────┘
```

---

## 📁 Folder Structure Explained

### `/lib` - Main Application Code
- **`main.dart`**: Entry point for the application
  - Initializes ScreenUtil for responsive design
  - Sets up Provider for state management
  - Configures app theme and home screen

- **`Screen/`**: Contains UI screens/pages
  - `homepage.dart`: Main weather display with 7-day forecast
  - `searchscreen.dart`: City search and weather details view

- **`api/`**: API integration layer
  - `apiservice.dart`: Handles all API calls to WeatherAPI

- **`providers/`**: State management classes
  - `weatherprovider.dart`: Manages weather data state and loading states

### `/images` - Static Assets
- Background images for different times of day
- Lottie JSON animation files

### `/test` - Testing
- Unit and widget tests for the application

### Platform-Specific Folders
- `/android`: Android-specific code and configurations
- `/ios`: iOS-specific code and configurations
- `/web`: Web platform implementation
- `/linux`, `/macos`, `/windows`: Other platform implementations

### Configuration Files
- `pubspec.yaml`: Project metadata and dependencies
- `analysis_options.yaml`: Dart analyzer settings
- `devtools_options.yaml`: DevTools configuration

---

## 💡 Usage

### Getting Weather Data
```dart
// Get weather data for a specific city
Provider.of<Weatherprovider>(context, listen: false).getData();

// Access weather data
final weatherData = Provider.of<Weatherprovider>(context).data;
final isLoading = Provider.of<Weatherprovider>(context).isloading;
```

### Dynamic Theme Based on Time
The app automatically changes its theme based on the current hour:
- **Morning (6 AM - 2 PM)**: Light theme with day background
- **Sunset (3 PM - 5 PM)**: Light theme with sunset background
- **Night (6 PM - 6 AM)**: Dark theme with night background

---

## 🔌 API Configuration

### WeatherAPI Integration
- **API Provider**: weatherapi.com
- **Endpoint**: `https://api.weatherapi.com/v1/forecast.json`
- **API Key**: Already configured in `apiservice.dart`
- **Features**: 
  - Current weather conditions
  - 7-day forecast
  - Location-based weather data

### Example API Response
```json
{
  "location": {
    "name": "New York",
    "country": "United States"
  },
  "current": {
    "temp_c": 20,
    "condition": {
      "text": "Partly cloudy"
    }
  },
  "forecast": {
    "forecastday": [...]
  }
}
```

---

## 📱 Responsive Design

The app uses `flutter_screenutil` for responsive design with:
- **Design Size**: 360 x 690 (base design reference)
- **MinTextAdapt**: Text scaling enabled
- **SplitScreenMode**: Supported for devices with split-screen capability

This ensures the UI looks consistent across all device sizes.

---

## 🎨 UI Components

- **Google Fonts**: Custom typography for better aesthetics
- **Cached Network Images**: Efficient image loading with caching
- **Lottie Animations**: Smooth loading animations
- **Dynamic Colors**: Theme colors change based on time of day
- **Responsive Layouts**: Adapts to different screen sizes

---

## 📝 License

This project is private and not published to pub.dev.

---

## 👤 Author

**Ritamnandy**

---

## 📧 Support & Feedback

For issues, feature requests, or feedback, please create an issue on the GitHub repository.

---

## 🙏 Acknowledgments

- WeatherAPI for weather data
- Flutter community for amazing packages
- Contributors and testers

---

*Last Updated: May 2026*
