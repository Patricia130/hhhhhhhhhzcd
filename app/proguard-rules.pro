-ignorewarnings
-keepattributes *Annotation*,SourceFile,LineNumberTable

# Manter anotações
-keepattributes Signature
-keepattributes Exceptions
-keepattributes InnerClasses

# Dagger
-keep class dagger.internal.codegen.** { *; }
-keep class javax.inject.** { *; }
-keep class * extends javax.inject.Provider { *; }
-keep class com.tochegando.cliente.appcommon.dependencies.** { *; }
-keep @javax.inject.Singleton class * { *; }
-keep @javax.inject.Inject class * { *; }
-keepclassmembers class * { @javax.inject.Inject *; }

# ButterKnife
-keep class butterknife.** { *; }
-dontwarn butterknife.internal.**
-keep class **$$ViewBinder { *; }
-keepclasseswithmembernames class * {
    @butterknife.* <fields>;
}
-keepclasseswithmembernames class * {
    @butterknife.* <methods>;
}

# Retrofit, OkHttp, Gson
-dontwarn okio.**
-dontwarn retrofit2.Platform$Java8
-keep class com.google.gson.** { *; }
-keepclasseswithmembers class * {
    @retrofit2.http.* <methods>;
}

# Manter classes do Android, Activities, Services, etc.
-keep public class * extends android.app.Activity
-keep public class * extends android.app.Application
-keep public class * extends android.app.Service
-keep public class * extends android.content.BroadcastReceiver
-keep public class * extends android.content.ContentProvider
-keep public class * extends android.view.View
-keep public class com.tochegando.cliente.** { *; }
-keep interface com.tochegando.cliente.** { *; }

# Manter Models (data classes)
-keep class com.tochegando.cliente.appcommon.datamodels.** { *; }
-keep class com.tochegando.cliente.taxiapp.datamodels.** { *; }

# Firebase
-keepnames class com.google.android.gms.measurement.AppMeasurement.ConditionalUserProperty { *; }

# Stripe
-keep class com.stripe.android.** { *; }

# Sinch
-keep class com.sinch.android.rtc.** { *; }

# Outras bibliotecas
-dontwarn com.google.android.libraries.places.**
-keep class com.google.android.libraries.places.** { *; }
-keep class com.hbb20.** { *; }
-keep class com.google.maps.android.** { *; }
