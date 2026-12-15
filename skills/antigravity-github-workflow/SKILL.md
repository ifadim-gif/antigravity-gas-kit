---
name: antigravity-github-workflow
description: >-
  Project classification, GitHub monorepo/repository structure, central
  PROJECTS_INDEX.md navigation, mandatory PROJECT_README.md changelog tracking,
  and Pre-Delivery Quality Gate (node --check, gas-fakes, security check, clasp
  push, and git sync) in Antigravity. Use this skill when starting a new project,
  browsing the project index, documenting changes, deploying with clasp, or
  preparing deliverables and Git commits.
---

## المهارة 4: `antigravity-github-workflow`
**(هيكلة المشاريع على GitHub، التوثيق التلقائي، وبوابات الجودة في Antigravity)**

### 1. بروتوكول تصنيف المشروع الجديد (إلزامي قبل كتابة أي كود)
عند طلب إنشاء أي مشروع جديد، **لا تبدأ بالبرمجة مباشرة**، بل اسأل المستخدم أولاً:
> **«أين تريد إضافة هذا المشروع؟**
> 1. ضمن أنظمة **سوبرماركت أبو فادي** (`abu-fadi-systems`)
> 2. ضمن أنظمة **الثانوية الشاملة** (`shamela-systems`)
> 3. **مشروع مستقل جديد** (مستودع خاص منفصل)»

وبناءً على الإجابة، أنشئ مجلد المشروع في المسار الصحيح وحدّث الفهرس المركزي `PROJECTS_INDEX.md`.

### 2. قواعد التسمية وهيكلة المستودعات (Monorepo per Entity)
* **تسمية المجلدات والملفات:** بالإنجليزية فقط، حروف صغيرة، وبدون مسافات (باستخدام `-` أو `_`).
* **توزيع المستودعات الخاصة (`Private Repositories`):**
  * `shamela-systems/` (أنظمة الثانوية الشاملة، مثل: `mashov-docs/`، `courses-v2/`، `teachers-attendance/`).
  * `abu-fadi-systems/` (أنظمة سوبرماركت أبو فادي، مثل: `suppliers-ledger/`).
  * مستودعات مستقلة للمشاريع المنفصلة (مثل: `conference-v2/`، `umrah-2026/`).
* **البنية القياسية داخل كل مجلد مشروع:** `src/`، `appsscript.json` (`V8` + `oauthScopes`)، `.clasp.json`، `.gitignore` (يستثني `node_modules`، `.env`، وملفات التوكنات المحلية)، و`PROJECT_README.md`.

### 3. فهرس المشاريع المركزي والتنقل الذكي (`PROJECTS_INDEX.md`)
* الحفاظ على ملف `PROJECTS_INDEX.md` يربط **اسم المجلد بالإنجليزية** مع **الاسم والشرح بالعربية**، والجهة التابع لها، وآخر حالة له.
* **عند طلب «فهرس المشاريع» (أو «أين وصلنا»):**
  1. عرض الفهرس منظماً بالعربية ومصنّفاً حسب الجهة (`الثانوية الشاملة` / `سوبرماركت أبو فادي` / `مشاريع مستقلة`) بأرقام تسلسلية واضحة.
  2. الطلب من المستخدم اختيار رقم أو اسم المشروع.
  3. فور الاختيار، فتح مجلد المشروع وقراءة `PROJECT_README.md` لاستحضار السياق والبدء فوراً.

### 4. قاعدة التوثيق التلقائي وسجل التحديثات (`PROJECT_README.md`)
* داخل كل مجلد مشروع جديد أو قائم، يُنشأ ويُحدَّث ملف `PROJECT_README.md` بالعربية بشكل مختصر ومنظم ويتضمن:
  * اسم المشروع (بالعربية والإنجليزية) والغرض منه.
  * أهم الروابط والمعرّفات المرتبطة به (معرّف Google Sheet ومجلد Drive).
  * هيكل الملفات الرئيسي ووظيفة كل ملف باختصار.
  * **سجل التحديثات (`Changelog`):** يُضاف سطر جديد تلقائياً أسفل الملف بعد أي إضافة أو تعديل أو إصلاح بالصيغة:
    `- [YYYY-MM-DD] | (إضافة / تعديل / إصلاح) | وصف واضح ومختصر للتغيير والملفات المتأثرة`

### 5. دورة التطوير المحلية، بوابة القبول، ومزامنة Git (`clasp` + `gas-fakes` + `Git`)
* **التخطيط والتعديلات الصغيرة:** تحديد الخطة والملفات المتأثرة قبل التنفيذ (`Plan-First`) والالتزام بتعديلات مركّزة (`Small Diffs`).
* **بوابة القبول قبل التسليم (`Pre-Delivery Gate`):**
  1. فحص `node --check` على جميع ملفات `.gs` ومقاطع `<script>` في HTML، والتحقق أن كل ملف `<= 500` سطر.
  2. اختبار المنطق محلياً عبر `gas-fakes` أو اختبارات وحدة سريعة عند توفرها.
  3. مراجعة أمان آلية (`Red-Team Check`): عدم تسرب أسرار في HTML (`Zero-Leak`)، وجود `requireSession_` / `requirePerm_`، خلو ملفات الخادم من دوال مساعدة مكشوفة لا تنتهي بـ `_`، وعدم وجود `JSON.stringify` في `onclick` أو صيغ غير متوافقة مع WebView (`?.` / `??`).
  4. التحقق من تحديث `PROJECT_README.md` (و`PROJECTS_INDEX.md` للمشاريع الجديدة).
* **النشر والمزامنة (`clasp` على Windows + `Git`):**
  * في Windows PowerShell استخدم `clasp.cmd` بدلاً من `clasp` لتجنّب قيود `ExecutionPolicy`.
  * عند استخدام `rootDir: "src"` في `.clasp.json`، **لا تضع `**/**` في `.claspignore`** حتى لا يتجاهل `clasp push` ملفات المشروع؛ استثنِ فقط ملفات التطوير (`node_modules/**`, `.git/**`, `PROJECT_README.md`) وتحقق دائماً عبر `clasp.cmd status` قبل الرفع.
  * بعد النشر عبر `clasp.cmd push` وتحديث النشر الحي، جهّز `git add` و`git commit` و`git push` برسالة واضحة بعد كل مرحلة مستقرة.
