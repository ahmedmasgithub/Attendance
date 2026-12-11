# Keep JavascriptInterface methods
-keepclassmembers class com.attendance.app.MainActivity$AndroidBridge {
    @android.webkit.JavascriptInterface <methods>;
}
