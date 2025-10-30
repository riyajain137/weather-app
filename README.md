# 🌤️ Weather App

A beautiful Flutter weather application that provides real-time weather information for any city worldwide.

![Flutter](https://img.shields.io/badge/Flutter-3.0+-blue.svg)
![Dart](https://img.shields.io/badge/Dart-3.0+-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## ✨ Features

- 🔍 **City Search** - Search weather for any city worldwide
- 🌡️ **Real-time Weather** - Current temperature in Celsius
- ⏰ **Hourly Forecast** - View weather predictions for the next hours
- 💧 **Detailed Information** - Humidity, wind speed, and pressure
- 📱 **Responsive Design** - Works on mobile, tablet, and web
- 🎨 **Modern UI** - Beautiful dark theme with smooth animations

## 🚀 Live Demo

Check out the live demo: [Weather App](https://weatherapp-16fd1.web.app)

## 📸 Screenshots

<!-- Add screenshots here -->
<img width="481" height="1004" alt="image" src="https://github.com/user-attachments/assets/542fcf41-92bd-4e6d-bb2f-c1ff0e55dada" />
<img width="471" height="1007" alt="image" src="https://github.com/user-attachments/assets/6f68214f-7f64-4ce2-ad63-bd64dc44e339" />


## 🛠️ Built With

- [Flutter](https://flutter.dev/) - UI framework
- [OpenWeather API](https://openweathermap.org/api) - Weather data
- [Firebase Hosting](https://firebase.google.com/products/hosting) - Web hosting
- [HTTP Package](https://pub.dev/packages/http) - API requests
- [Intl Package](https://pub.dev/packages/intl) - Date formatting

## 📋 Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (3.0 or higher)
- OpenWeather API Key
- Firebase account (for deployment)

## 🔧 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/weather_app.git
   cd weather_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Set up API Key** ⚠️ **IMPORTANT**
   - Rename `lib/secrets_example.dart` to `lib/secrets.dart`
   - Get your free API key from [OpenWeather](https://openweathermap.org/api)
   - Open `lib/secrets.dart` and replace `'YOUR_API_KEY_HERE'` with your actual API key:
     ```dart
     const String openWeatherAPIKey = 'your_actual_api_key_here';
     ```
   - **Note:** `secrets.dart` is gitignored and will never be committed

4. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Platform Support

| Platform | Supported |
|----------|-----------|
| Android  | ✅        |
| iOS      | ✅        |
| Web      | ✅        |
| Windows  | ✅        |
| macOS    | ✅        |
| Linux    | ✅        |

## 🌐 Deployment

### Web (Firebase Hosting)

1. **Build web app**
   ```bash
   flutter build web --release
   ```

2. **Deploy to Firebase**
   ```bash
   firebase deploy --only hosting
   ```

### Android

```bash
flutter build apk --release
```

### iOS

```bash
flutter build ipa --release
```

## 📁 Project Structure

```
weather_app/
├── lib/
│   ├── main.dart                    # App entry point
│   ├── weather_screen.dart          # Main weather screen
│   ├── city_search_bar.dart         # Search widget
│   ├── additional_info.dart         # Info card widget
│   ├── weather_forecast_details.dart # Hourly forecast widget
│   └── secrets.dart                 # API keys (gitignored)
├── android/                         # Android platform files
├── ios/                            # iOS platform files
├── web/                            # Web platform files
├── pubspec.yaml                    # Dependencies
└── README.md                       # This file
```

## 🔑 Environment Variables

Create `lib/secrets.dart`:

```dart
const String openWeatherAPIKey = 'your_api_key_here';
```

**Note:** This file is gitignored for security.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**Riya Jain**

- GitHub: [Riya Jain](https://github.com/riyajain137)
- LinkedIn: [Riya Jain](https://www.linkedin.com/in/riya-jain-657721316/?utm_source=share&utm_campaign=share_via&utm_content=profile&utm_medium=android_app)

## 🙏 Acknowledgments

- [OpenWeather](https://openweathermap.org/) for providing the weather API
- [Flutter](https://flutter.dev/) for the amazing framework
- [Firebase](https://firebase.google.com/) for hosting

## 📮 Support

Give a ⭐️ if you like this project!

For issues and questions, please open an issue on GitHub.

---

Made with ❤️ using Flutter
