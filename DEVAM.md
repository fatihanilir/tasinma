# Cebinden Eve — kaldığın yerden devam

Bu dosya, Cursor sohbetindeki kararları ve bekleyen işleri özetler.
Yeni bilgisayarda: `git checkout cursor/ev-alim-hesaplayici` → Cursor’a
“DEVAM.md’yi oku, kaldığımız yerden devam et” de.

**Şifre / anahtar dosyası yok.** İmza anahtarı GitHub’da değildir.

## Son durum (12 Ara 2026)

- **Play üretimi:** Erişim onaylandı. **1.0.1 (4)** üretimde incelemeye gönderildi (12 Ara ~14:05). Ülke: yalnızca Türkiye. Kapalı testteki **Sürümü yükselt** düğmesine basılmadı. Onay genelde birkaç saat–3 gün. Yönetilen yayınlama açıksa onaydan sonra bir kez **Yayınla** gerekir. Yayından sonra AdMob → Android uygulaması → **Mağaza ekle**.
- **AAB:** `C:\Users\RAGNAR\Downloads\cebindeneve-1.0.1-4.aab` ve `C:\Users\RAGNAR\cebindeneve-keys\cebindeneve-1.0.1-4.aab`. Upload SHA-1 `3D:14:DB:C9:…`.
- **iOS:** App Store’da 1.0 (3) yayında. 1.0.1 (4) Mac’ten yüklendi; incelemeye gönderilip gönderilmediği bu notta doğrulanmadı. Mağaza dili hâlâ İngilizce görünebilir; `tr` düzeltmesi repoda, bir sonraki iOS sürümünde gider.
- **Firebase:** Proje `cebinden-eve` **Blaze** (ödeme hesabı “Firebase Payment”, para birimi TRY). 90 günlük deneme, 300 $ kredi. Aylık sabit ücret yok; ücretsiz kotalar duruyor, aşan kısım kullanıma göre. Proje bütçe uyarısı **100 TL** (e-posta, harcamayı kesmez). Kod değişikliği yok. 90. günden önce tam hesaba geç; geçilmezse proje ücretsiz plana döner.
- **AdMob:** Kimlik doğrulama tamam (12 Ara). Sıradaki adım minimum kazanç, sonra IBAN. iOS “Hazır”; reklam isteği gidiyor, Google `Ad failed to load : 3` (henüz doldurma yok).
- **Tasarım:** Kullanıcı Visual Studio / Claude ile tasarıma geçecek. Instagram görselleri `store/instagram/` (profile, post-1, post-2, post-3). Kökteki `.phone-play.png` ve `.phone-screen.png` repoya konmadı.
- **Vergi:** 20/B dilekçesi Başakşehir VD’de (11 Ara). Belge gelince banka hesabı, sonra Banka Bilgileri Bildirim Dilekçesi. 4-A’lı; e-Devlet SGK dökümünde 4-B borcu varsa düzelttir.

## Önceki durum (11 Ara 2026)

- **App Store’da yayında (10 Ara):** https://apps.apple.com/tr/app/cebinden-eve/id6839087075 — sürüm 1.0 (build 1.0.0 (3)), 174 ülke, ücretsiz. ATT ile onaylandı.
- **Play:** 12 testçi / 14 gün şartı tamam. **Üretime başvur** formu dolduruldu (Türkçe; testçi Fiverr, “Zor”, ilk yıl 0–10 bin). Google onayı bekleniyor. Onaydan sonra üretime 1.0.0 (3) sürümü konacak; herkese açık Play sayfası ancak o zaman açılır.
- **AdMob (pub-6659689615274144):** ödeme profili tamam, W-8BEN **Onaylandı** (hizmet geliri %0, Türkiye, 31 Ara 2029’a kadar). Ödeme eşiği ₺200. iOS uygulaması App Store’a bağlandı ve app-ads.txt doğrulandı; AdMob uygulama incelemesi 2–3 gün. Hesap onayı bekleniyor.
- **AdMob GDPR mesajı** yayında (iOS + Android, gizlilik `https://cebindeneve.com/gizlilik`, “İzin vermeyin” açık). IDFA açıklama mesajı **eklenmedi** (ATT kodda var).
- **Eksik:** IBAN girilmedi; hesap onayından sonra Ödemeler → ödeme yöntemi ekle. Android’in AdMob mağaza bağlantısı, Play üretim sayfası açılınca yapılacak.
- **AdMob hesabı onaylandı (11 Ara).** iOS uygulaması “Hazır”. Test cihazı: iPhone (IDFA, sallayınca Reklam İnceleyici). Kimlik doğrulama bekliyor.
- **Reklam teşhisi (11 Ara):** Android logcat’te izin (gdprApplies 0) ve SDK başlatma tamam; reklam isteği gidiyor, cevap `Ad failed to load : 3` (doldurma yok). Kod sağlam; yeni hesap/uygulama için Google henüz reklam vermiyor.
- **Vergi:** GVK 20/B istisna belgesi dilekçesi Başakşehir VD’ye verildi (11 Ara, “Uygulama Geliştiriciliği”). Belge gelince 20/B banka hesabı açılacak, sonra Banka Bilgileri Bildirim Dilekçesi. 4-A’lı olduğu için Bağ-Kur primi beklenmiyor; e-Devlet SGK dökümünü kontrol et.

### Sıradaki sürüm 1.0.1 (4) — repoda hazır

- Hesap ekranında reklam artık ev fiyatı girilmeden de gösteriliyor (`calculator_screen.dart`, `hasValidInput` şartı kaldırıldı).
- **Mac:** `git pull` → `flutter pub get` → Xcode Archive → Organizer’da **1.0.1 (4)** → Upload. App Store Connect’te **+ Sürüm: 1.0.1** aç, build 4’ü seç, “Bu sürümdeki yenilikler”: “Hata düzeltmeleri ve iyileştirmeler.” → İncelemeye gönder. Sürüm numarasını değiştirme.
- **Android:** Play üretim erişimi **onaylandı (12 Ara)**. AAB 1.0.1 (4) Windows’ta imzalandı (upload SHA-1 `3D:14:DB:C9:…`): `C:\Users\RAGNAR\Downloads\cebindeneve-1.0.1-4.aab` ve `C:\Users\RAGNAR\cebindeneve-keys\cebindeneve-1.0.1-4.aab`. Üretim → Yeni sürüm oluştur ile yüklenecek. Yayından sonra AdMob → Android uygulaması → Mağaza ekle.
- **AdMob kimlik doğrulama tamam (12 Ara).** Sırada minimum kazanç, sonra banka bilgileri.
- **Mac (11 Ara 15:04):** 1.0.1 (4) arşivlendi ve yüklendi (Uploaded with warnings; uyarılar her zamanki SDK/dSYM). App Store Connect’te 1.0.1 sürümü açıldı; build seçimi ve incelemeye gönderme kullanıcıda.

### HATIRLAT: App Store’da dil “İngilizce” görünüyor

Mağaza sayfasındaki dil, App Store Connect’ten değil uygulama paketinden okunur. iOS projesi `en` ayarlıydı. Repoda düzeltildi (11 Ara): `ios/Runner/Info.plist` → `CFBundleDevelopmentRegion` = `tr` ve `CFBundleLocalizations` = `[tr]`; `project.pbxproj` → `developmentRegion = tr`, `knownRegions` içinde `tr`. 1.0.1 (4) bu ayar olmadan yüklendi.

Kullanıcı arayüz değişiklikleri yapacak; dil düzeltmesi onlarla birlikte bir sonraki iOS sürümünde (ör. 1.0.2) gidecek. O sürüm hazırlanırken kullanıcıya hatırlat; yüklemeden sonra mağaza sayfasında dilin “Türkçe” göründüğünü kontrol et.

## Önceki durum (3 Ara 2026, öğleden sonra)

Sürüm repoda **`1.0.0+3`**. Mac’te `pubspec.yaml` sürümünü değiştirme. `git pull` sonrası numara zaten 3.

Yeni Windows (`C:\Users\RAGNAR\Desktop\tasinma-cursor-ev-alim-hesaplayici`). Git ve GitHub CLI (`fatihanilir`) hazır. Flutter 3.50.1: `C:\Users\RAGNAR\dev\flutter` (PATH’te değil). JDK 17: `C:\Program Files\Eclipse Adoptium\jdk-17.0.21.10002-hotspot`. Android SDK: `C:\Users\RAGNAR\Android\Sdk`.

- **Anahtarlar (bu PC):** `C:\Users\RAGNAR\cebindeneve-keys\` (`upload-keystore.jks`, `key.properties`). `storeFile` bu yola çevrildi. Mac kopyası duruyor: `/Users/melisa/cebindeneve-keys/` (storeFile Mac yolu). İkisini birbirinin üstüne kopyalama. Şifreler dosyada.
- **AAB 1.0.0 (3)** bu Windows’ta imzalandı. Upload SHA-1 `3D:14:DB:C9:…` doğrulandı. Dosya: `C:\Users\RAGNAR\Downloads\cebindeneve-1.0.0-3.aab` ve `C:\Users\RAGNAR\cebindeneve-keys\cebindeneve-1.0.0-3.aab`. Eski paket `cebindeneve-1.0.0-2.aab`; onu Play’e tekrar yükleme.
- **Play:** Kapalı test **Alpha**, sürüm **3 (1.0.0)**. Yayın özetinde “Tam kullanıma sunma” yalnızca bu kapalı test içindir. **1 değişikliği incelemeye gönder** denildi (3 Ara ~13:40). Düğmeye basıldığı ekrandan sonra doğrulanmadı. **Sürümü yükselt** yok. Aynı kanala yüklemek 14 gün sayacını sıfırlamaz. Üretim kilitli.
- **Kod 1.0.0 (3):** iOS’ta reklamdan önce ATT (`NSUserTrackingUsageDescription`). Gizlilik, koşullar, rehber, SSS uygulama içi tarayıcıda. Hesap silme: profil → **Hesap ayarları** → Hesabımı sil. Çıkışta onay. Paylaş, Play’de değerlendir (yalnızca Android), sürüm satırı. Ayrı profil düzenleme yok.
- **App Store hâlâ 1.0 (2), ret 5.1.2(i).** Etikete dokunma. Mac işi aşağıda.
- **Fiverr:** Touseef’e güncellemenin aynı kapalı teste geleceği söylenecek. Testçiler Play’den 3’ü kurup grupta kalacak.

### Mac’te yapılacak (sürüm zaten 3, numarayı artırma)

1. `git pull` → `flutter pub get`
2. Xcode → `ios/Runner.xcworkspace` → Product → Clean Build Folder → Any iOS Device → Archive. Organizer’da **1.0.0 (3)** olduğunu kontrol et.
3. Distribute App → App Store Connect → Upload.
4. TestFlight’ta build 3 **Complete** olunca, **Missing Compliance** çıkarsa dışa aktarma sorusuna **No**.
5. İstersen kendi iPhone: uygulamayı sil, TestFlight’tan 3’ü kur, ilk açılışta ATT penceresi çıksın.
6. App Store Connect → sürüm **1.0** → Build → **1.0.0 (2)** kaldır → **+** → **1.0.0 (3)** → Done → Save.
7. **App Privacy**’ye dokunma.
8. Review Notes’a ekle: ATT ilk açılışta, reklam SDK’sından önce, iPhone ve iPad’de aynı. Hesap silme: profil → Hesap ayarları → Hesabımı sil.
9. Ret mesajına Reply: “Build 1.0.0 (3) requests App Tracking Transparency before any ad. Details are in the Review Notes.”
10. **Update Review** / **Resubmit**. Durum **Waiting for Review** olmalı.

Android’i Mac’te yeniden derleme. Site (`firebase deploy`) bu sürüm için ayrıca yayınlanmadı.

## Önceki durum (29 Kas 2026)

Dal `cursor/ev-alim-hesaplayici`, sürüm `pubspec.yaml` `1.0.0+2`. Klavye düzeltmesi bu sürümde: mobilde sayfa klavyeye göre küçülür, altta “Klavyeyi kapat” çıkar. Kod commit’lendi (`69a967c`).

- **Play kapalı test:** 1.0.0 (2) aynı kapalı test kanalında yayınlandı (25 Kas akşam). “Sürümü yükselt” denmedi; o, üretime taşır. 14 günlük sayaç bu yüzden sıfırlanmaz. Fiverr’daki kişiye güncellemeyi Play’den alması, gruptan çıkmaması söylendi. Üretime hâlâ başvurulmayacak; 12 testçi 14 gün dolmadan kilitli.
- **AAB bu Mac’te derlendi** (JDK ve Android SDK yoktu, kuruldu). İmzalı dosya: `~/Downloads/cebindeneve-1.0.0-2.aab`. Sertifika upload anahtarı (SHA-256 `A7:95:B6…`). Windows’ta yeniden derlemeye gerek yok; Play’e yüklendi. Flutter 3.50.1 Gradle 9.3.1 istiyor, projede 9.1.0 var. Bu Mac’te `flutter build appbundle --release --android-skip-build-dependency-validation` ile geçildi. Wrapper yükseltimedi.
- **Anahtarlar:** Windows kopyası `C:\Users\Fatih-ANILIR\cebindeneve-keys\` (storeFile Windows yolu). Mac kopyası `/Users/melisa/cebindeneve-keys/` (storeFile Mac yolu). İkisini birbirinin üstüne kopyalama. Şifreler dosyada; buraya yazılmadı.
- **App Store:** 1.0.0 (1) reddedildi (27 Kas ekranı). Kural **2.1.0 Performance: App Completeness**, başlık **Guideline 2.1 - Information Needed**. Kod hatası değil; video ve yazılı cevap istiyor. Yayın hâlâ manuel ve herkese açık sayfa yok. Ayrıntı aşağıda, “App Store reddi”. **Update Review**’a basıldığı bu sohbette doğrulanmadı.
- **TestFlight 1.0.0 (2)** yüklendi (25 Kas ~19:45). Organizer: “Upload completed with warnings”. Ret değil: iOS 26.5 SDK notu (Nisan 2027) ve FirebaseAnalytics / FirebaseFirestoreInternal dSYM eksikleri. 18:30 arşivi yanlışlıkla build 1’di (`Generated.xcconfig` eskiydi); yüklenen 19:13 arşivi build 2.
- **Dış grup “my friend”:** 1.0.0 (2) **Waiting for Review** (25 Kas 23:02). Beta incelemesi bitmeden davet maili, kod ve public link çalışmaz. Individual Testers de dış testtir, beklemeyi kısaltmaz.
- **İç test, 3 arkadaş:** Users and Access → People, rol **Marketing**, yalnızca Cebinden Eve, **Create Apps işaretli değil**. Davet mailleri gitti. Kabul edip Active olunca: TestFlight → Fatih → Testers **+** → listeden seç. Builds’te 1.0.0 (2) yoksa oraya da ekle. Ondan sonra TestFlight maili gider. İlk mail yalnızca App Store Connect davetidir; siteyi kurcalamadan kabul edip kapatsınlar.

---

## Proje özeti

- **Site:** https://cebindeneve.com — Flutter web hesaplayıcı `/hesapla/`,
  statik rehber/araçlar `site/` + `tools/build_site.py`.
- **Firebase proje:** `cebinden-eve` (hesap: `ffatihanilir@gmail.com`)
- **Paket / bundle ID:** `com.cebindeneve.app` (Android + iOS aynı)
- **Git dalı:** `cursor/ev-alim-hesaplayici` → `github.com/fatihanilir/tasinma`
- **Öncelik:** AdSense onayı + Play Store / App Store yayın + AdMob geliri.
  Asıl ürün uygulama (`/hesapla` / native app); site AdSense ve organik trafik için.

## Yerelde çalıştırma

```bash
git clone https://github.com/fatihanilir/tasinma.git && cd tasinma
git checkout cursor/ev-alim-hesaplayici
flutter pub get
tools/build_all.sh          # public/ üretir (gitignore’da)
firebase login              # ffatihanilir@gmail.com
firebase serve --only hosting --host 0.0.0.0 --port 5000
# http://127.0.0.1:5000/
```

Yayına almak: `tools/build_all.sh && firebase deploy --only hosting`

Android AAB: `flutter build appbundle --release`  
Çıktı: `build/app/outputs/bundle/release/app-release.aab`

## Taşınması gereken (GitHub dışı)

`~/cebindeneve-keys/` klasörünü USB / AirDrop ile yeni Mac’e aynı yola kopyala:

- `upload-keystore.jks` — Play güncelleme imzası (kaybedersen güncelleme yükleyemezsin)
- `key.properties` — şifreler burada

Upload SHA-1 (Firebase’e kayıtlı):  
`3D:14:DB:C9:89:63:DE:37:5E:EA:6D:B4:8B:73:D1:58:77:54:0C:27`

---

## AdSense (web)

- Yayıncı: `ca-pub-8974319907510791`
- Ret nedeni (yaklaşık): düşük değerli içerik + politika. `/hesapla` Flutter canvas
  AdSense’e uygun değil → reklamsız + `noindex`. Reklam sadece içerik sayfalarında.
- `ads: no` sayfalar: destek, gizlilik, hakkimizda, hesap-silme, iletisim, kosullar, 404.
- Sitemap gönderildi (~30 sayfa). İnceleme isteği için: 2–4 hafta trafik + indeks bekle;
  acele etme. Trafiği ana sayfa / rehberlere yönlendir (`/hesapla` değil).
- `ads.txt`: `google.com, pub-8974319907510791, DIRECT, f08c47fec0942fa0`

## AdMob (uygulama) — gerçek kimlikler kodda

| | Kimlik |
|---|---|
| Android App ID | `ca-app-pub-6659689615274144~2500061789` |
| Android Banner | `ca-app-pub-6659689615274144/6382245284` |
| iOS App ID | `ca-app-pub-6659689615274144~2443000277` |
| iOS Banner | `ca-app-pub-6659689615274144/4177260484` |

- AdMob yayıncı numarası AdSense’ten **farklı** (`6659…` vs `8974…`) — ayrı hesap;
  AdMob’da ödeme bilgisi ayrıca girilmeli.
- `app-ads.txt` yayında: https://cebindeneve.com/app-ads.txt  
  Play / App Store “web sitesi” alanına `https://cebindeneve.com` yazılacak.
- Debug derlemede Google test reklamları; release’te gerçek birimler.
- AB izin formu (UMP) kodda var; AdMob’da Privacy & messaging → GDPR mesajı yayınlanmalı.

## Firebase / Google Cloud

- Web / Android / iOS uygulamaları Firebase’de kayıtlı.
- App Check: web’de Recaptcha; mobilde şimdilik kapalı (başlatırken çökme/hata).
- Authentication’da **Apple** giriş yöntemini açmak iOS için gerekli (henüz kullanıcıya kaldı).
- Google ile giriş sağlayıcısı açık olmalı. Web client ID
  (`lib/firebase_options.dart` → `googleServerClientId`):
  `381980641519-hskendkgt9ivm58pp0rkdus1cti9d0se.apps.googleusercontent.com`
  Firebase Authentication → Google ekranındaki Web client ID bununla aynı kalacak.
- Cloud **Android key (auto created by Firebase)** kısıtı **None**.
  Boş **Android apps** listesiyle kaydetme; anahtar bütün uygulamaları reddeder.
  iOS anahtarı iOS uygulamalarına, Browser anahtarı HTTP referrer’a kısıtlı.
- OAuth consent: **In production**, **External**. **Back to testing** / **Make internal** yok.

Play’in uygulama imzalama SHA-1’i Firebase’e eklendi (21 Kas 2026).
Android OAuth istemcisi aynı gün oluştu, parmak izi bununla aynı:

`F0:C9:60:74:75:AD:6F:FE:22:53:C8:3F:8C:5A:E4:9E:1E:91:9A:75`

Firebase’de duran diğer parmak izleri: upload SHA-1 `3D:14:DB:…`,
bir SHA-1 daha `AC:95:56:…`, upload SHA-256 `A7:95:B6:…`.
**Play’den kurulan APK’nın gerçek imzası** (telefondan `apksigner` ile okundu, 24 Kas 2026).
Google ile giriş bu ikisi Firebase’e eklenince çalıştı:

- SHA-1 `06:52:DC:A3:27:46:DB:D5:77:41:B2:11:02:88:6B:7F:17:DA:6D:F0`
- SHA-256 `3D:7D:68:A3:BA:19:28:3F:F2:B1:37:53:8A:0F:A8:2F:BD:AF:3D:53:F5:BE:B9:19:AD:6B:01:35:62:08:C9:0F`

`F0:C9:60…` ve `CF:9F:E0…` Play sayfasından kopyalandı ama yüklü APK’ya uymadı.
Firebase’de zararsız; silme. Emin olmak için Play sayfasına değil, kurulu APK’ya bak:
`adb shell pm path com.cebindeneve.app` → `adb pull` → `apksigner verify --print-certs`.

## Play Console — 23 Kas 2026

Hesap kişisel, kimlik doğrulandı. Uygulama: Cebinden Eve,
`com.cebindeneve.app`, Türkçe, ücretsiz. Satıcı beyanı: satıcı hesabı değil.

Bitenler: veri güvenliği, reklam kimliği (evet, amaç reklam), devlet uygulaması hayır,
finans özelliği yok, içerik derecelendirmesi, hedef kitle 18+, reklam beyanı,
gizlilik `https://cebindeneve.com/gizlilik`, hesap silme `https://cebindeneve.com/hesap-silme`.
Mağaza ayarı: kategori Finans, e-posta `info@cebindeneve.com`, site `https://cebindeneve.com`,
telefon boş. Mağaza girişi kaydedildi. Yapay zeka beyanı: öğeleri etiketleme.

Kapalı test (Alpha) sürümü `1.0.0 (1)` yayında. Kanal **Etkin**.
Ülkeler: Türkiye ve Pakistan, ikisi de **Hedeflenen**. Yeni sürüm oluşturma.
Test listesi **MyLocation**, 25 e-posta (25 Kas 2026). Listeye yazmak katılım
sayılmaz. Sayaç, bağlantıyı açıp katılan kişi 12 olunca başlar.
Herkese açık mağaza adresi açılmaz. Katılım bağlantısı:
`https://play.google.com/apps/testing/com.cebindeneve.app`

Fiverr: Touseef Ijaz, 14 gün / testçi siparişi satın alındı. Satıcıya Play
Console erişimi verilmez. Yalnızca bu bağlantı ve listedeki Gmail’ler.
Testçiler bağlantıyı aynı Gmail ile açıp katılacak, kuracak, uygulamayı bir kez
açacak ve 14 gün çıkmayacak.

Play paket ekranındaki DEX optimizasyonu %26 ve 16 KB notu ret değildir.
SafetyNet bildirimi de ret değildir (`firebase_app_check`, mobilde kapalı).

Üretim kilitli. **Üretime başvur** gri kalır. Şart: en az 12 kişi aynı anda
kayıtlı kalsın, sonra 14 gün. E-posta listesine yazmak yetmez; bağlantıdan katılmak sayılır.

Yüklenen AAB bu Windows makinede üretildi:
`build/app/outputs/bundle/release/app-release.aab` (20 Kas 2026).
İmza doğrulandı. Flutter’ın native sembol soyma adımı cmdline-tools yüzünden
exit 1 verdi; paket yine de oluştu. cmdline-tools sonradan kuruldu, temiz
yeniden derleme yapılmadı. JAVA_HOME PyCharm JBR olmasın
(`jlink` yok). Bu makinede Temurin 17:
`C:\Users\Fatih-ANILIR\jdks\jdk-17.0.21.1+2`.

Mağaza görselleri `store/play/` içinde:

- `icon-512.png` — 512×512
- `feature-1024x500.png` — 1024×500
- `01-giris.png`, `02-hesap.png`, `03-faiz.png`, `04-taksit.png`, `05-kirilim.png`
  — 1080×1920

Anahtar klasörü bu makineye kopyalandı:
`C:\Users\Fatih-ANILIR\cebindeneve-keys\` (`upload-keystore.jks`, `key.properties`).
`key.properties` içindeki `storeFile` Windows yoluna çevrildi. Şifreler dosyada;
buraya yazma. Mac kopyası ayrıca `/Users/melisa/cebindeneve-keys/` (storeFile Mac
yolu). Windows’ta bu klasörü kullan; Mac dosyasını üstüne yazma.
`firebase login` bu Windows makinede yapıldı (`ffatihanilir@gmail.com`).

## Google ile giriş — çözüldü (24 Kas 2026)

Play’den kurulan sürümde Google ile giriş çalışıyor. Sebep: yüklü APK’nın
imzası Firebase’e eklenen parmak izleriyle uyuşmuyordu. Yukarıdaki
`06:52:DC…` SHA-1 ve `3D:7D:68…` SHA-256 eklenince düzeldi.

Uygulamadaki hata metni bütün istisnaları yutuyor (`lib/providers/auth_provider.dart`
→ `_friendlyError`); gerçek kod için `adb logcat`.

Sıradaki: Fiverr testçilerinin katılımını bekle. Kontrol panelinde kayıtlı
testçi 12 olunca 14 gün sayacı başlar. Ondan önce üretime başvurma.
Aynı kapalı test kanalına yeni sürüm yüklemek sayacı sıfırlamaz; 1.0.0 (2)
böyle yayınlandı. “Sürümü yükselt” üretime taşır, ona basma.

Play bildirimi (23 Kas): `play-services-safetynet:18.0.0` kullanımdan kalkıyor.
Kaynak `firebase_app_check`; mobilde etkinleştirilmiyor. Ret değil, testi durdurmaz.

## App Store / Xcode

- Apple Developer alındı. Xcode **26.6** bu Mac’te kurulu (`/Applications/Xcode.app`).
- Bundle: `com.cebindeneve.app` (Android ile aynı).
- iOS kod: Apple ile giriş butonu (yalnızca iOS), `Runner.entitlements` (Sign In with Apple),
  AdMob App ID `Info.plist`’te hazır. `DEVELOPMENT_TEAM` henüz boş — Xcode’da Team seçilecek.
- **Biten (25 Kas 2026):** Firebase Authentication → Apple açık (Service ID boş = native iOS için
  normal; web Apple girişi yoksa gerekmez). developer.apple.com → App ID `com.cebindeneve.app`,
  Sign In with Apple, Primary App ID. App Store Connect’te uygulama: **Cebinden Eve**.
- **Eksik:** `ios/Runner/GoogleService-Info.plist` repoda yok — Firebase Console → Project
  settings → iOS app → Download; `ios/Runner/` altına koy.
- **Biten:** Xcode hesabı `fatihanilir@icloud.com`. Team **FATIH ANILIR** (ID `A7GD3M5C8D`, Individual, Admin). **MESUT KUZU** seçilmeyecek. Bundle `com.cebindeneve.app`. Sign In with Apple capability duruyor. Hedef: Any iOS Device.
- **Biten (25 Kas 12:27):** iPhone bir kez takıldı, development profili oluştu. Signing Certificate: Apple Development FATIH ANILIR (`2B8KLP38FW`). Kırmızı cihaz hatası gitti. Telefonun bağlı kalması gerekmez.
- **Archive iptali (25 Kas 12:28):** Saniyede düşüyordu. Sebep: bu Mac’te Flutter 3.41.7 / Dart 3.11.5, proje Dart ^3.12.2 istiyor. `ios/Flutter/Generated.xcconfig` ve `FlutterGeneratedPluginSwiftPackage` yoktu; Xcode bunu Build Canceled yazdı.
- **Düzeltildi:** Flutter **3.50.1** (Dart 3.14.0). `flutter pub get` ile iOS dosyaları üretildi.
- **Yüklendi (25 Kas 14:00):** Xcode Organizer’da Runner 1.0.0 (1), `com.cebindeneve.app`, Team FATIH ANILIR. Durum: **Uploaded with warnings**. Uyarılar ret değil (iOS 26.5 SDK notu, Nisan 2027’ye kadar; Firebase/Google dSYM eksikleri).
- **İşlendi (25 Kas 14:10):** TestFlight’ta 1.0.0 (1) upload **Complete**, sürüm durumu **Ready to Submit**. Sarı nokta hata değil. 90 gün içinde incelemeye eklenmezse build düşer.
- **Mağaza sayfası (25 Kas, kaydedildi):** Türkçe tanıtım, açıklama, anahtar kelimeler, destek ve pazarlama URL’si, telif `2026 Fatih Anılır`. Kategori Finance, alt başlık “Evin gerçek maliyeti”. Fiyat $0. Çin ana karası hariç 174 ülke. Gizlilik URL `https://cebindeneve.com/gizlilik`. iPhone ekran görüntüleri 1206×2622. Build 1 sürüm sekmesinde.
- **Gizlilik yayınlandı (25 Kas):** 8 veri türünün amacı dolduruldu ve Publish edildi. E-posta, diğer finansal bilgi, müşteri desteği, kullanıcı kimliği, ürün etkileşimi: kimliğe bağlı, izleme yok. Kaba konum ve cihaz kimliği: analitik + üçüncü taraf reklam, izleme var. Reklam verisi: üçüncü taraf reklam, izleme var.
- **Yaş sınırı kaydedildi:** 4+. Reklam var; kısıtlamasız web, kullanıcı içeriği, sosyal, mesajlaşma, kumar, tıbbi içerik yok. “Not Applicable” (çocuklara özel değil, yükseltilmedi).
- **Content Rights kaydedildi:** “No, this app does not contain, show, or access third-party content.”
- **İnceleme bilgisi kaydedildi:** telefon `+905377356183`, ad fatih, soyad anılır, e-posta `info@cebindeneve.com`. Sign-in required kapalı (kullanıcı adı/şifre yok). Not: hesaplama giriş gerektirmez, Google/Apple yalnızca kaydetmek için, ücretsiz ve reklamlı. Yayın: **Manually release this version** (onaydan sonra kendiliğinden yayına girmez).
- **iPad görselleri (25 Kas):** 13 inç slotuna 5 adet 2064×2752 yüklendi (giriş, hesap, faiz, taksit, kırılım). iPhone dosyaları bu slota konmadı.
- **İncelemeye gönderildi (25 Kas 17:17):** Draft Submission → Submit for Review. Sonuç: **1 Item Submitted**, iOS App 1.0 / 1.0.0 (1). Apple en fazla 48 saat diyor; bitince e-posta gelir. Onaydan sonra elle yayınlanacak. Çin ana karası uyum formları doldurulmadı (uygulama orada satılmıyor). Xcode’da yeniden yükleme yok.
- **TestFlight iç grup (25 Kas 17:35):** Grup adı Fatih. `fatihanilir@icloud.com` (Fatih ANILIR) eklendi, durum Invited. Build 1 grupta. Beta incelemesi yok; telefonda TestFlight uygulaması aynı Apple ID ile açılınca kurulur.
- **Klavye düzeltmesi 1.0.0 (2) (25 Kas):** Mobilde Scaffold klavyeye göre küçülüyor (web’de küçülmüyor). İlan linki ve Başlık klavyenin üstüne kayıyor. “Klavyeyi kapat” çubuğu, kaydırınca kapanma; klavye açıkken Yeni ev/Kaydet ve sabit reklam gizli. Test: `test/keyboard_test.dart`.
- **iOS build 2 TestFlight’ta (25 Kas ~19:45).**
- **Android 1.0.0 (2) kapalı testte yayınlandı.** AAB bu Mac’te derlendi; Windows anahtarı yerinde. Ayrıntı yukarıda.
- **App Store reddi (ekran 27 Kas 2026):** Apps listesinde **iOS 1.0 Rejected**. Gönderim 25 Kas 17:18, Submission ID `cac1b274-2fac-4878-a485-818d4670b86d`. Apple mesajı 25 Kas 23:33, **Unresolved Issues**. **Resubmit to App Review** video hazır olmadan basılmayacak. Ayrı destek talebi yok.
- Apple’ın istediği: fiziksel iPhone kaydı, kayıt uygulama açılışıyla başlar; hesap açma, giriş ve hesap silme görünsün. Notes alanına amaç, kurulum, dış servisler, bölge farkı olmadığı ve bunun banka/kredi aracısı olmadığı yazılacak. Video **Reply to App Review** ekidir. Notes metni sohbette duruyor (hesaplayıcı, Firebase Auth, Firestore, AdMob; Çin ana karası yok).
- 27 Kas akşamı **Reply to App Review** açıktı, metin yapıştırılmıştı (yaklaşık 2585 karakter), dosya **Processing…** idi. **Reply** o anda griydi. Build seçimi bu pencerede değil: sürüm **1.0** → **Build** → **1.0.0 (1)** kaldır → **+** → **1.0.0 (2)** → **Done** → **Save**. Listede yoksa TestFlight’ta **Missing Compliance** → dışa aktarma sorusuna **No**. **Save** sonrası, build satırı **1.0.0 (2)** ise ve video gönderildiyse **Update Review**. Bu basış sohbette doğrulanmadı. Doğrulanmadan “yeniden incelemede” yazma.

## Ürün kararları (kısa)

- Logo tıklanınca web’de ana sayfaya döner; native app’te no-op.
- `/hesapla` yavaş: splash + logo küçültme + ana sayfada `main.dart.js` prefetch.
- 24 Kas 2026: `firebase.json`’daki `no-cache` → `public, max-age=0, must-revalidate,
  s-maxage=31536000`. `no-cache` Firebase CDN’de her isteği MISS yapıyordu; şimdi HIT.
  Firebase her deploy’da CDN önbelleğini kendisi temizler. Yayında.
- Kalan yavaşlık Firebase/Fastly (Milano POP) yolunda: `main.dart.js` HTTP/2 ile
  rastgele 40–60 sn. gstatic / storage.googleapis.com aynı ağda hep <1 sn.
  Çözüm seçeneği: `main.dart.js`’i Cloud Storage’dan sunmak (Blaze gerekir) ya da
  deferred import ile bölmek. Kullanıcı şimdilik bırakmayı seçti.
- Hesap ekranında reklam, ev fiyatı boşken de istenir (1.0.1). Google reklam vermezse alan boş kalır.
- Sticky banner ile Kaydet butonu arasında boşluk (kazara tıklama politikası).
- Trafik / reklam linkleri: ana sayfa veya rehber; UTM önerilir.

## Destek e-postaları

- `info@cebindeneve.com` (destek)
- Admin: `ffatihanilir@gmail.com`

---

*Son güncelleme: 2026-12-12 — Play 1.0.1 (4) üretimde incelemede. Firebase Blaze. AdMob kimlik doğrulandı; IBAN kazanç eşiğinden sonra.*
