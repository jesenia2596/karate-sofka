plugins {
	java
}

group = "com.karate.qa"
version = "1.0-SNAPSHOT"

java {
	toolchain {
		languageVersion.set(JavaLanguageVersion.of(17))
	}
}

repositories {
	mavenCentral()
}

dependencies {
	testImplementation("com.intuit.karate:karate-junit5:1.4.1")
}

tasks.test {
	useJUnitPlatform()
}