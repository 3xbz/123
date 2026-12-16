# FrameWarp لـ FiveM: Reflex 2 Frame Warp مع OptiScaler

نسخة FiveM من [FrameWarpASI](https://github.com/Imadbein46/FrameWarpASI). الكود نفسه، وما تغيّر هو طريقة
التحميل وإعدادات تناسب FiveM. التفاصيل التقنية والحدود في [README.en.md](README.en.md).

FiveM ما يحمّل Ultimate ASI Loader، لكن OptiScaler (الأبسكيلر اللي في مجلد `plugins`) فيه محمّل ASI خاص فيه:
يحمّل كل ملف `.asi` من مجلد الـ plugins حقه ويشغّل `InitializeASI`، وهذا بالضبط اللي يحتاجه FrameWarp.

> **تنبيه:** البلوقن يحقن نفسه في اللعبة ويهوك الرسم والماوس. FiveM والسيرفرات عندهم أنتي-تشيت، وممكن
> يطردك سيرفر أو يتبند حسابك. جربه على مسؤوليتك، ويفضّل في سيرفر محلي أول.

## المتطلبات

- كرت RTX وتعريف NVIDIA حديث.
- OptiScaler شغّال في FiveM (نسخة فيها خيار `LoadAsiPlugins`).
- ملف `nvngx_latewarp.dll` من لعبة تملكها وفيها Reflex 2 (شوف README.en.md).
- Visual C++ Runtime.

## البناء

ادفع الريبو على GitHub وحمّل ناتج الـ workflow اسمه `build` (فيه `FrameWarp.asi` و`FrameWarp.ini`).
أو شغّل `build.bat` على ويندوز مع Visual Studio 2022 وGit LFS.

## التركيب

**الطريقة السريعة:** فك ملف الـ build، وحط `nvngx_latewarp.dll` جنب `install.bat`، وسكّر FiveM، وشغّل `install.bat`.
هو ينسخ الملفات ويفعّل `LoadAsiPlugins=true` في `OptiScaler.ini`، ويحفظ نسخة احتياطية `OptiScaler.ini.bak`.

**يدوياً:**

1. افتح `%localappdata%\FiveM\FiveM.app\plugins`. هنا ملف OptiScaler (عادة `dxgi.dll`) و`OptiScaler.ini`.
2. في `OptiScaler.ini` تحت `[Plugins]` خلّه كذا:
   ```ini
   [Plugins]
   Path=auto
   LoadAsiPlugins=true
   ```
3. سوّ مجلد اسمه `plugins` **داخل** مجلد plugins حق FiveM، وحط فيه الثلاثة:
   ```
   FiveM.app\plugins\plugins\FrameWarp.asi
   FiveM.app\plugins\plugins\FrameWarp.ini
   FiveM.app\plugins\plugins\nvngx_latewarp.dll
   ```
   (`Path=auto` معناها مجلد `plugins` جنب ملف OptiScaler. لو غيّرت `Path` حطهم في المسار اللي اخترته.)
4. طفّ Frame Generation (DLSS-G / FSR-FG / OptiFG) في OptiScaler.
5. شغّل FiveM وادخل سيرفر. لازم يطلع عداد FPS والجراف فوق الشاشة.

## الأزرار (الإعداد الافتراضي لـ FiveM)

| الزر | الوظيفة |
|---|---|
| F6 | عداد FPS والتأخير |
| F7 | جراف الفريمات |
| Scroll Lock | تشغيل/إيقاف Reflex 2 Frame Warp (F8 محجوز لكونسول FiveM) |
| F9 | Reflex Low Latency، خلّه طافي إذا شغّال Reflex من OptiScaler |
| F11 | المعايرة: اضغط، لف 360 درجة بالضبط، اضغط مرة ثانية |
| Ctrl+PageUp/PageDown | الحساسية +/- 2% |

لو سيرفرك يستخدم F6 أو F7، غيّر الأكواد في `FrameWarp.ini`.

## الضبط في GTA V

- الـ Warp يصحّح **لف الكاميرا بالماوس فقط**. أفضل نتيجة في **منظور الشخص الأول**، وفي الشخص الثالث بيكون غلط.
- حط `HorizontalFov` على الـ FOV الأفقي حقك، وبعدين سوّ معايرة F11 داخل اللعبة.
- غطِّ الماب والـ HUD بمستطيلات `Keep1`..`Keep8` عشان ما يتحركون.
- `RawInput=0` هو الافتراضي هنا: البلوقن يراقب الماوس بس وما يلمس إدخال FiveM. لو F11 قال إن حركة الماوس قليلة جرّب `RawInput=1`.

## إذا ما اشتغل

- **ما فيه `FrameWarp.log` جنب البلوقن ولا في `%TEMP%`:** OptiScaler ما حمّله. افتح لوق OptiScaler ودوّر على
  `Checking ... for *.asi`، يقول لك أي مجلد يدوّر فيه.
- **اللعبة تكرش:** حط `Enabled=0` في `FrameWarp.ini`. إذا وقف الكرش فالمشكلة من البلوقن، أرسل `FrameWarp.log`.
- **خطأ 0xBAD0000B:** مكتبة NVIDIA رفضت الميزة. جرّب بدون Frame Generation، أو نسخة ثانية من `nvngx_latewarp.dll`.
- **يشتغل متأخر أو ما يلقط السواب تشين:** سمّ الملف `FrameWarp-loadlate.asi` عشان OptiScaler يحمّله بعد 30 ثانية.

## الحالة

GTA V لعبة DirectX 11، ومسار DX11 (الجسر إلى D3D12) في FrameWarp **ما انجرّب على جهاز حقيقي** إلى الآن، وFiveM
بالذات ما انجرّب. أول تجربة لك هي الاختبار الحقيقي، فارسل `FrameWarp.log` لو صار شي.
