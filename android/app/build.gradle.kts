plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // يجب أن يأتي Flutter Gradle Plugin بعد Android و Kotlin
    id("dev.flutter.flutter-gradle-plugin")

    // أضف هذا السطر لتفعيل Google Services (Firebase)
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.workshop_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.workshop_app"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.8.0"))

    // الخدمات التي تحتاجها من Firebase
    implementation("com.google.firebase:firebase-analytics")
    // يمكن أيضاً إضافة مثلاً Auth أو Firestore:
    // implementation("com.google.firebase:firebase-auth")
    // implementation("com.google.firebase:firebase-firestore")
}