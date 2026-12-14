# هيكل المشروع بصيغة Markdown (Structures Markdown Friendly Dart)

English: [README.md](README.md).

فيه نسخة بايثون من السكربت: [structures_markdown_friendly_python](https://github.com/Makintoshz/structures_markdown_friendly_python).

سكربت Dart صغير يحوّل هيكل مجلدات المشروع لشجرة فيها أيقونة 📂 للمجلدات و📄 للملفات.

يمر على المجلد وكل المجلدات اللي داخله، يرتّب الأسماء، ويكتب الشجرة في ملف `structure.txt` مرسومة بخطوط `┣` و`┗` و`┃`.\
الصق النتيجة في محادثة زي ما هي، أو في README أو issue داخل code block (```` ``` ````) عشان Markdown يحافظ على الخطوط.

السكربت يقرأ المجلدات بس، والملف الوحيد اللي يكتبه هو `structure.txt`، وإذا كان موجود ينكتب فوقه.\
ملفات `.DS_Store` يتجاهلها.

> [!WARNING]
> **إخلاء مسؤولية:** السكربت مقدّم **"كما هو" وبدون أي ضمان**.\
> المطوّر والمساهمين **مو مسؤولين** عن أي ضرر، ولا عن ضياع البيانات، ولا عن أي خسارة بسبب استخدام المشروع أو عدم القدرة على استخدامه.\
> استخدامك له على مسؤوليتك.

## التشغيل

السكربت يقرأ مجلد `demo` اللي جنبه.\
إذا تبي مجلد ثاني (مثل `lib`)، غيّر `Directory('demo')` في `structures_markdown_friendly.dart` لاسم المجلد.

انسخ `structures_markdown_friendly.dart` جنب المجلد اللي تبي هيكله، وبعدين شغّل:

```bash
dart run structures_markdown_friendly.dart
```

الشجرة تنحفظ في `structure.txt` بنفس المكان.

### جرّبه

في المستودع مشروع Flutter تجريبي داخل مجلد [demo](demo).\
شغّل الأمر فوق في هذا المجلد، وبيبدأ `structure.txt` كذا:

```text
📂 demo
┃
┣ 📄 main.dart
┗ 📂 src
  ┣ 📂 core
  ┃ ┣ 📂 constants
  ┃ ┃ ┗ 📄 colors.dart
  ┃ ┃
  ┃ ┣ 📂 di
  ┃ ┃ ┗ 📄 injection.dart
  ┃ ┃
  ┃ ┗ 📂 error
  ┃   ┣ 📄 exceptions.dart
  ┃   ┗ 📄 failures.dart
  ┃
  ┣ 📂 features
  ┃ ┗ 📂 todos
  ┃   ┣ 📂 data
  ...
```

## الرخصة

حقوق النشر (c) 2026 Makintoshz.\
مرخّص تحت [GNU Affero General Public License v3.0](LICENSE) (AGPL-3.0).\
المشروع مقدّم كما هو وبدون ضمان، شوف إخلاء المسؤولية فوق.

## ادعمني

إذا المشروع فادك، تقدر تدعمه من هنا:

- **Bitcoin (BTC):** `bc1qzygngwzmvtm8ec3lufxn38p5le37yncst0ptme`
- **Ethereum (ETH):** `0xf657Bc52bb3eFC44276f521aa947229c92A22651`
- **USDT (TRON / TRC20):** `TSnDYLQnwF9uBwj1p9N1chL8EYbwgWjRhS`
- **PayPal:** https://www.paypal.com/ncp/payment/TMERR4EV3MGXG
- **Ko-fi:** https://ko-fi.com/makintoshz
