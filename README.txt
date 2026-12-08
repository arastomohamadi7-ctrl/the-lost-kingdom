راهنمای ساخت APK از طریق گیت‌هاب
=================================

1) یک ریپازیتوری جدید و خالی در GitHub بساز (Public).
2) در صفحه ریپو: Add file -> Upload files
   همه فایل‌ها و پوشه‌های این ZIP را (settings.gradle، build.gradle، gradle.properties، پوشه app و پوشه .github) آپلود کن.
   ⚠️ پوشه .github حاوی workflow است. اگر با مرورگر آپلود کردی، مطمئن شو پوشه .github/workflows/build.yml هم آپلود شده.
   (اگر آپلود پوشه مخفی سخت بود، فایل build.yml را بساز:
     مسیر: .github/workflows/build.yml — محتوا: همان فایل build.yml موجود در ریشه)
3) بعد از آپلود، به تب Actions برو. workflow با نام "Build APK" خودکار اجرا می‌شود.
   اگر اجرا نشد: Actions -> Build APK -> Run workflow.
4) صبر کن ~5 تا 10 دقیقه. بعد از پایان:
   - از صفحه اجرا (Artifacts) فایل TheLostKingdom-APK.zip را دانلود کن؛ داخلش app-debug.apk
   - یا از بخش Releases، آخرین release را باز کن و فایل APK را دانلود کن.

نصب: فایل APK را روی گوشی باز کن و "نصب از منابع ناشناس" را برای مرورگر/فایل‌منیجر فعال کن.

نکته‌ها:
- بازی کاملاً آفلاین است (فایل index.html داخل assets قرار دارد).
- بیلد debug امضا شده (با کلید debug) است و روی گوشی نصب می‌شود.
- برای تغییر نام/آیکون/شناسه اپ: app/src/main/res/values/strings.xml و AndroidManifest.xml و app/build.gradle
- برای ارتقای نسخه: versionCode را در app/build.gradle زیاد کن، وگرنه اندروید اجازه به‌روزرسانی نمی‌دهد.
