# تطبيق متابعة الحضور والغياب (Android)

مشروع Android Studio / Gradle يغلّف صفحة `index.html` كتطبيق أندرويد مستقل يعمل بالكامل دون إنترنت.

## المزايا المدمجة في الأندرويد
- حفظ البيانات محلياً عبر `localStorage` داخل التطبيق.
- اختيار ملف واحد أو عدة ملفات (`Excel` / `CSV` / `JSON`) للاستيراد.
- تصدير الملفات مباشرة إلى مجلد **التنزيلات (Downloads)** عبر `AndroidBridge.saveBase64File`.
- الطباعة أو التصدير إلى **PDF** بصيغة أفقية A4 عبر `AndroidBridge.printPage`.
- إغلاق القوائم والنوافذ المنبثقة والشريط الجانبي عند الضغط على زر الرجوع في الهاتف.

## طرق استخراج ملف APK

### 1) عبر GitHub Actions (بدون تثبيت Android Studio)
1. ارفع المجلد الرئيسي (`Attendance`) أو محتويات `android-app` إلى مستودع على GitHub.
2. افتح تبويب **Actions** وشغّل مهمة **Build Android APK**.
3. بعد انتهاء البناء، نزّل ملف **attendance-app-debug** من قسم **Artifacts** وفك ضغطه للحصول على `app-debug.apk`.

### 2) عبر Android Studio محلياً
1. افتح مجلد `android-app` في **Android Studio**.
2. انتظر اكتمال مزامنة Gradle.
3. من القائمة العلوية اختر: `Build > Build Bundle(s) / APK(s) > Build APK(s)`.

## تحديث واجهة التطبيق
عند إجراء أي تعديل على ملف `index.html` في المجلد الرئيسي، انسخه إلى المسار التالي قبل إعادة البناء:
`app/src/main/assets/index.html`
