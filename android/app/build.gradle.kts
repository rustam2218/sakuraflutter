plugins {
    id("com.android.application")
    id("kotlin-android")
    id("com.google.gms.google-services")   // 🔥 плагин Firebase
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    // Лучше, чтобы namespace совпадал с applicationId
    namespace = "com.sakura.sakuraplants"

    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // Application ID ДОЛЖЕН совпадать с тем, что в Firebase
        applicationId = "com.sakura.sakuraplants"
        // версии берём из flutter
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // пока подписываем дебаг-ключом, чтобы flutter run --release работал
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

