plugins {
    kotlin("jvm") version "1.9.23"  // Update ke versi terbaru
    application
    id("com.github.johnrengelman.shadow") version "8.1.1"
}

group = "com.projectuas.penjadwalan"
version = "1.0.0"

repositories {
    mavenCentral()
}

dependencies {
    implementation("mysql:mysql-connector-java:8.0.33")
    implementation("org.jetbrains.kotlin:kotlin-stdlib")
}

application {
    mainClass.set("com.projectuas.penjadwalan.MainKt")
}

// SET SEMUA KE JAVA 21
kotlin {
    jvmToolchain(21)
}

tasks.withType<org.jetbrains.kotlin.gradle.tasks.KotlinCompile> {
    kotlinOptions.jvmTarget = "21"
}

tasks.withType<JavaCompile> {
    sourceCompatibility = "21"
    targetCompatibility = "21"
}

tasks.withType<Jar> {
    manifest {
        attributes["Main-Class"] = "com.projectuas.penjadwalan.MainKt"
    }
    duplicatesStrategy = DuplicatesStrategy.EXCLUDE
    from(sourceSets.main.get().output)
    dependsOn(configurations.runtimeClasspath)
    from({
        configurations.runtimeClasspath.get().filter { it.name.endsWith("jar") }.map { zipTree(it) }
    })
}