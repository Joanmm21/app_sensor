plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    // Actualizado a 36 para cumplir con los requisitos de geolocator
    compileSdk = 36
    namespace = "com.example.app_sensor"

    sourceSets {
        getByName("main").java.srcDirs("src/main/kotlin")
    }

    defaultConfig {
        applicationId = "com.example.app_sensor"
        // ARCore requiere como mínimo el SDK 24
        minSdk = 24
        targetSdk = 36
        versionCode = 1
        versionName = "1.0"
    }

    // Sincronización de versiones de Java para evitar error de "Inconsistent JVM-target"
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = "17"
    }
}

flutter {
    source = "../.."
}

dependencies {
    // Forzamos el uso de Kotlin 2.1.0 para que coincida con nuestro parche
    implementation("org.jetbrains.kotlin:kotlin-stdlib:2.1.0")
}