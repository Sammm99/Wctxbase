allprojects {
 repositories {
    mavenCentral()
    maven { url "https://jitpack.io" }
 }
}
implementation("com.reown:android-core:release_version")
implementation("com.reown:walletkit:release_version")
-keepattributes *Annotation*

-keep class com.sun.jna.** { *; }
-keepclassmembers class com.sun.jna.** {
    native <methods>;
    *;
}

-keep class uniffi.** { *; }

# Preserve all public and protected fields and methods
-keepclassmembers class ** {
    public *;
    protected *;
}

-dontwarn uniffi.**
-dontwarn com.sun.jna.**
