---
name: gas-comms-reports-export
description: >-
  Smart communication, reporting, printing, import/export, and digital passes
  engine for Google Apps Script apps: WhatsApp studio (session-safe sending,
  templates, UTF-8 vCard export), dual Gmail/MailApp delivery, chunked batch
  jobs for Excel/SheetJS and BOM-safe Arabic CSV, isolated RTL print/PDF views,
  QR passes, scanner, and touch digital signatures. Use this skill when adding
  messaging, notifications, Excel/CSV import-export, printing, PDFs, or QR badges.
---

## المهارة 3: `gas-comms-reports-export`
**(التواصل الذكي، التقارير، الطباعة، الاستيراد/التصدير، والبطاقات)**

### 1. استوديو واتساب الذكي وجهات الاتصال
* **توحيد الرقم دولياً:** تحويل `05XXXXXXXX` تلقائياً إلى `9725XXXXXXXX` (لـ `wa.me`) و`+9725XXXXXXXX` (لـ `vCard`).
* **3 أوضاع إرسال لحل مشكلة طرد جلسة الحاسوب:**
  1. `whatsapp://send?phone=...&text=...` (تطبيق الحاسوب مباشرة).
  2. `window.open('https://web.whatsapp.com/...', 'app_wa_tab')` (إعادة استخدام نفس التبويب).
  3. `copy_only` (نسخ فوري للحافظة).
* **محرك القوالب الذكي:** دعم المتغيرات التلقائية حسب الجنس (`{اللقب}`, `{{المخاطبة}}`) وتتبّع الانضمام للمجموعات عبر مسار عبور (`?page=join&token=...`).
* **تصدير جهات اتصال `vCard (.vcf)`:** ترميز `UTF-8` (`VERSION:3.0`) مع حقل لاحقة اسم مخصّصة (`<الاسم> - <اللاحقة>`) وفلتر للمنضمّين/غير المنضمّين.

### 2. البريد الإلكتروني المزدوج ورسائل التحقق (`Email OTP`)
* **`gmail_compose` (الافتراضي لإرسال المستخدم الشخصي):** فتح رابط `mail.google.com/mail/?view=cm...` بـ `to` أو `bcc`.
* **`MailApp` (الإرسال المباشر من الخادم):** قالب HTML متجاوب مع `replyTo`، وفحص الحصة اليومية المتبقية (`getRemainingDailyQuota()`)، مع توفير دالة مالك `ownerTestEmailQuota()` لتفويض صلاحية `script.send_mail` في محرر Apps Script.
* **تصميم بريد `Email OTP` الواضح والعملي:** وضع رمز الـ 6 أرقام في عنوان الرسالة (`Subject`) ليظهر فوراً من الإشعار الخارجي، وعرضه داخل بطاقة HTML عربية بخط ضخم وتباين عالٍ مع `user-select: all` لسهولة النسخ السريع (لأن Gmail يعطّل JavaScript لأزرار النسخ داخل البريد).

### 3. الاستيراد والتصدير الذكي ومحرك المهام المجزأة (`Excel, CSV & Chunked Jobs`)
* **محرك المهام المجزأة (`Chunked Batch Runner`):** تقسيم عمليات الاستيراد/التصدير والإرسال الكبيرة إلى دفعات (`batchSize = 25–50`) تُدار من الواجهة مع شريط تقدم حي لتجنب تجاوز مهلة 6 دقائق في GAS.
* **استيراد Excel على العميل (`SheetJS`):** تعرّف ذكي على رؤوس الأعمدة العربية والعبرية، تنظيف الأرقام المخزنة كنصوص، وإرسال دفعات منظمة للخادم.
* **تصدير Excel حقيقي:**
  * من العميل عبر `SheetJS` مع تفعيل اتجاه الورقة: `ws['!views'] = [{ RTL: true }]`.
  * من الخادم عبر إنشاء شيت مؤقت وتصديره بـ `UrlFetchApp.fetch(.../export?format=xlsx)` مع `OAuthToken` ثم حذفه.
* **تصدير CSV عربي سليم:** إضافة علامة `UTF-8 BOM (\uFEFF)` في بداية الملف ليفتح مباشرة في Excel دون تشويه الحروف.
* **مُنتقي الأعمدة (`Column Picker`):** إتاحة اختيار الأعمدة المطلوبة قبل الطباعة أو التصدير.

### 4. محرك الطباعة، PDF، البطاقات، والتوقيع الرقمي
* **الطباعة العربية السليمة (`@media print`):** حاوية طباعة معزولة بترويسة وتذييل رسمي، `print-color-adjust: exact`، `page-break-inside: avoid`، وتأخير `win.print()` بمقدار `500ms` لضمان اكتمال الرسم.
* **صور Drive في الطباعة:** جلب الصور من Drive كـ `Base64` (`getBatchReceiptImagesBase64`) لتجاوز قيود CORS/Auth في نافذة الطباعة، مع رابط بديل لملفات PDF.
* **بطاقات الدخول والاعتماد والشهادات الدفعية (PDF + QR):** رسم بطاقة `PNG + QR` عبر `HTML5 Canvas` مع تنزيل مباشر ومشاركة أصلية للهواتف (`Web Share API / navigator.share`)، وماسح QR فوري (`html5-qrcode`) بالكاميرا الخلفية مع تنبيه صوتي واهتزاز، بالإضافة إلى قوالب طباعة نظيفة (`page-break-after: always`) لإصدار بطاقات اعتماد رسمية وشهادات مشاركة/فوز جماعية محمية بفحص الجلسة والملكية وبتاريخ `DD/MM/YYYY`.
* **التوقيع الرقمي باللمس:** مكوّن `HTML5 Canvas Signature Pad` خفيف لحفظ التوقيع في Drive وإدراجه في سندات الطباعة.
