# دليل التغليف لمتجر Google Play (TWA / APK)

الهدف: تغليف تطبيق بحر (PWA على GitHub Pages) كتطبيق Android عبر Trusted Web Activity باستخدام Bubblewrap، دون تغيير بنية التطبيق.

## لماذا TWA وليس Capacitor
- التطبيق صفحة واحدة تعمل بالكامل على الويب، وTWA يعرضها كما هي بمتصفح Chrome داخل التطبيق: لا طبقة أصلية تُكسر، والتحديثات تصل فور نشر الصفحة دون إعادة بناء APK.

## المتطلبات (تحتاج حسابات/أجهزة أحمد)
1. حساب Google Play Console (رسوم 25$ لمرة واحدة) — بحساب أحمد.
2. جهاز به JDK 17+ وAndroid SDK (أو Android Studio) لتوليد مفتاح التوقيع وبناء الحزمة.
3. نطاق التطبيق منشور على HTTPS (GitHub Pages الحالي يفي بالشرط).

## خطوات البناء
1. ثبّت Bubblewrap: `npm install -g @bubblewrap/cli`
2. هيّئ المشروع من رابط الـ manifest المنشور:
   `bubblewrap init --manifest https://<username>.github.io/BAHR/manifest.webmanifest`
   - الاسم: بحر (BAHR) — الحزمة المقترحة: `com.qamarartwork1.bahr` (قراره النهائي لأحمد).
   - الأيقونات: تُسحب من الـ manifest (icon-512 + maskable جاهزان بالشعار الحقيقي).
3. ولّد مفتاح التوقيع واحفظه بأمان (لا يُرفع لأي مستودع):
   `keytool -genkeypair -v -keystore bahr.keystore -alias bahr -keyalg RSA -keysize 2048 -validity 10000`
4. اربط التطبيق بالموقع عبر Digital Asset Links: أنشئ `.well-known/assetlinks.json` على النطاق ببصمة SHA-256 لمفتاح التوقيع (Bubblewrap يولّد المحتوى الجاهز). **ملاحظة:** GitHub Pages يخدم `.well-known` بدون مشاكل عند تعطيل Jekyll (ملف `.nojekyll`).
5. ابنِ الحزمة: `bubblewrap build` ثم وقّعها، والمخرَج `app-release-signed.apk` / `.aab` (المتجر يفضّل AAB: `bubblewrap build --skipPwaValidation` ثم `bundletool` أو خيار AAB في Bubblewrap الحديث).
6. ارفع الـ AAB إلى Play Console، وأكمل بيانات المتجر: الوصف العربي، لقطات الشاشة (الموجودة في حزمة التسليم)، أيقونة 512، صورة المتجر 1024×500، سياسة الخصوصية (privacy.html منشورة أصلاً)، تصنيف المحتوى، نموذج أمان البيانات (البيانات المحلية على الجهاز + حساب Supabase اختياري + الدفع عند الاستلام).

## فحوص قبل الرفع
- [ ] assetlinks.json منشور ويستجيب 200 بصيغة JSON صحيحة.
- [ ] فتح التطبيق بدون شريط عنوان المتصفح (TWA موثق).
- [ ] العمل أوفلاين للشاشات الأساسية (النواة مخزنة في SW).
- [ ] تسجيل الدخول والأدوار الثلاثة يعملان من داخل الـ TWA.
- [ ] المتجر يعرض المنتجات الحقيقية وسلة الدفع عند الاستلام كاملة.

## ما لا يحتاجه Play
- لا أذونات خاصة (الموقع الجغرافي اختياري ويُطلب داخل الصفحة عند الحاجة فقط).
- لا دفع داخل التطبيق (الدفع عند الاستلام)، فلا حاجة لنظام فوترة Play.
