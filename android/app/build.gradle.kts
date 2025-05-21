plugins {
    id("com.android.application")
    id("com.google.gms.google-services")  // Firebase 관련 플러그인
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")  // Flutter 관련 플러그인
}

android {
    namespace = "com.example.dormitory_manage_system"
    compileSdk = flutter.compileSdkVersion

    // NDK 버전 추가
    ndkVersion = "27.0.12077973"  // Firebase 의존성에 맞춰 NDK 버전 수정

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.dormitory_manage_system"
        minSdk = 21
        targetSdk = 34
        versionCode = 1
        versionName = "1.0.0"
    }
}
