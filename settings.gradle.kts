plugins {
    id("org.gradle.toolchains.foojay-resolver-convention") version "0.8.0"
}
rootProject.name = "penjadwalan_kegiatan"

// Jika ada subproject
include("app")

// Konfigurasi repositori
dependencyResolutionManagement {
    repositories {
        mavenCentral()
        google()
        maven { url = uri("https://jitpack.io") }
    }

    versionCatalogs {
        create("libs") {
            library("mysql", "mysql:mysql-connector-java:8.3.0")
            library("jcalendar", "com.toedter:jcalendar:1.4")
            library("flatlaf", "com.formdev:flatlaf:3.3")
            library("kotlinx-serialization", "org.jetbrains.kotlinx:kotlinx-serialization-json:1.6.0")
        }
    }
}