---
name: modern-rtl-ui-ux
description: >-
  Modern responsive RTL Arabic/Hebrew UI/UX standards for web apps and Google
  Apps Script HtmlService, including client-branded neutral identity, mobile
  native-feel navigation, smart interactive sortable/paginated tables,
  Enter-to-Next forms, offline sync queue, dark mode, and SaaS accessibility.
  Use this skill whenever building, styling, or upgrading frontend HTML/CSS/JS
  interfaces, forms, dashboards, or tables.
---

## المهارة 2: `modern-rtl-ui-ux`
**(الواجهات العصرية المتجاوبة، الجداول التفاعلية، وتجربة المستخدم)**

### 1. قاعدة الهوية والتوقيع (محايدة ومرنة)
* **الأولوية لهوية المشروع/العميل:** تعتمد الواجهة ألوان وشعار الجهة المستفيدة عبر متغيرات CSS (`--primary`, `--accent`, `--bg`, `--surface`).
* **بدون توقيع مبرمج إلزامي:** لا يتم إضافة أي شعار أو عبارة «تمت البرمجة بواسطة...» بشكل افتراضي؛ تُدار الهوية الشخصية لاحقاً عبر مهارة مستقلة.

### 2. الملاحة العصرية وتجربة الهاتف (`Native App Feel`)
* **الشريط العلوي الذكي (`Smart Auto-Hide Header`):** يختفي بنعومة عند التمرير للأسفل (`scrollY > 60`) لتوسيع مساحة العرض، ويعود فورياً عند أي تمرير خفيف للأعلى لإظهار العناصر المهمة (البحث/الإجراء السريع).
* **شريط التنقل السفلي للهاتف (`Modern Bottom Navigation`):** ثابت أسفل الشاشة لأهم 4–5 صفحات بأيقونات عصرية موحّدة (`Lucide` أو `FontAwesome 6`)، مع مراعاة `env(safe-area-inset-bottom)` لهواتف iOS.
* **وضع ملء الشاشة الهجين (`Hybrid Fullscreen / F11 Mode`):**
  * يفعّل `document.documentElement.requestFullscreen()` على الحاسوب وأندرويد.
  * ويفعّل بالتوازي **وضع التركيز الكامل (`Zen / 100dvh Mode`)** الذي يخفي الترويسة والقائمة الجانبية والفوتر ويوسّع مساحة العمل لـ `100%` (يعمل بسلاسة على iOS وشاشات الاستقبال والجداول).

### 3. محرك الجداول الذكية التفاعلية (`Smart Interactive Table Engine`)
* **الفرز بالنقر على رأس العمود (`▲ / ▼`):** مع تمييز تلقائي لنوع البيانات:
  * نصوص عربية/عبرية عبر `localeCompare('ar')` / `'he'`.
  * أرقام ومبالغ ونسب (تجاهل رموز `₪`, `%`, `,` تلقائياً للفرز الرقمي الحقيقي).
  * تواريخ (`dd/mm/yyyy` و`yyyy-mm-dd`).
* **رأس جدول ثابت (`Sticky Header`)** أثناء التمرير.
* **التحول التلقائي لبطاقات على الهاتف (`Responsive Card-Table`)** مع زر تبديل بين عرض الجدول والبطاقات.
* **ترقيم الصفحات (`Client-Side Pagination`)** (25 / 50 / 100 صف) لحماية أداء المتصفح.
* **إصلاح محاذاة الأرقام في RTL:** إبقاء `td.num { display: table-cell; direction: ltr; unicode-bidi: isolate; text-align: left; white-space: nowrap; }` لمنع انهيار أعمدة الجدول.

### 4. التفاعلات الذكية ومعايير SaaS الحديثة
* **سلوك مفتاح `Enter` الذكي (`Enter-to-Next & Smart Submit`):**
  * في الحقول الفردية (بحث، دخول، OTP، إدخال باركود): الضغط على `Enter` ينفّذ الإجراء الأساسي فوراً.
  * في النماذج متعددة الحقول: الضغط على `Enter` ينقل التركيز (`focus`) إلى الحقل الظاهر والفعّال التالي تلقائياً، وفي الحقل الأخير ينفّذ زر الحفظ الأساسي.
  * في `<textarea>`: يبقى `Enter` لسطر جديد، و`Ctrl + Enter` ينفّذ الإرسال.
* **طابور المزامنة دون اتصال (`Offline Sync Queue`):** حفظ الإدخالات الميدانية في `localStorage` عند انقطاع الشبكة مع شارة حالة واضحة، وإعادة الإرسال تلقائياً فور عودة الاتصال مع `requestId` لمنع التكرار.
* **السرعة الشعورية والوصول (`A11y`):** `Skeleton Loaders` + `Optimistic UI` + `Undo Toast` (5 ثوانٍ للتراجع) + `Smart Empty States` + لوحة الأوامر السريعة (`Ctrl + K`) + إغلاق النوافذ بـ `Esc` وخصائص `aria-*`.
* **التفاصيل الفنية:** تنسيق التواريخ أثناء الكتابة (`dd/mm/yyyy`)، تحميل النوافذ المنبثقة عند الطلب (`On-Demand Modal Loading`)، تدمير نسخ `SortableJS` بـ `.destroy()` قبل إعادة الإنشاء مع بديل Modal للهاتف، وبدائل آمنة (`safeAlert`) إذا تعثّر CDN الخاص بـ `SweetAlert2`.
* **الخطوط والوضع الليلي واللغات:** خط `Cairo` للعربية و`Inter` للأرقام، حماية أيقونات `FontAwesome` بقواعد `!important`، دعم الوضع النهاري/الليلي في `localStorage`، ودعم ثنائية اللغة (`I18N` عربي/عبري) عند الحاجة.
