# Durak Dostu - Product Requirements Document

## 1. Problem Tanimi
- Hedef Kullanici: Gorme engelli ve az goren bireyler, ozellikle kampus, hastane ve toplu tasima gibi sabit hedef noktalara tek basina ulasmaya calisan kullanicilar
- Problem: Kullanici hedef noktaya ne kadar yaklastigini bagimsiz sekilde anlayamiyor; otobus duragi, bina girisi ya da belirli bir kapinin onunden fark etmeden gecmek yaygin bir sorun
- Kanit: Bu repo icindeki [docs/user-research.md](./docs/user-research.md) dosyasi gorusme taslagi ve not yapisini icerir
- Not: Teslimden once bu dosyadaki yer tutucular gercek 3 kullanici veya uzman gorusmesi ile doldurulmalidir

## 2. Cozum Onerisi
- Mobilin rolu neden kritik: GPS, titreşim, ekran okuyucu duyurulari ve offline yerel kayit bir arada kullaniliyor
- Deger onermesi: "Hedef noktani bir kez kaydet, yaklastikca telefonun hem titresin hem sana sesli duyursun."
- Benzersizlik: Klasik navigasyon yerine tek bir mikro hedefe odaklaniyor; bina girisi, durak, eczane veya sinif kapisi gibi son 50-100 metre problemini cozmeyi hedefliyor

## 3. Rakip Analizi
| Rakip | Eksigi | Bizim farkimiz |
|-------|--------|----------------|
| Google Maps sesli navigasyon | Son metre hassasiyetinde bina kapisi / durak odakli degil | Kullanici kendi mikro hedefini kaydediyor |
| Seeing AI | Cevresel tanima guclu ama konum tabanli son metre rehberi degil | GPS + titresim + offline hedef hafizasi |
| Generic location reminder app | Ekran okuyucu ve dusuk gorus senaryosuna ozel degil | Buyuk buton, kontrast ve Semantics duyurulari |

## 4. Kullanici Hikayeleri
- US-1: Kullanici olarak kampuste belirli bir bina girisini kaydedip tekrar geldigimde yaklastigimi dokunsal olarak anlamak istiyorum
- US-2: Kullanici olarak hedefe ne kadar uzak oldugumu tek dokunusla ogrenecek kadar basit bir akis istiyorum
- US-3: Kullanici olarak internet yokken de hedef kayitlarimi ve gecmis taramalarimi gorebilmek istiyorum

## 5. MVP Kapsami
- [x] Mevcut konumu hedef nokta olarak kaydetme
- [x] GPS ile hedefe uzaklik olcme
- [x] Hedefe uzak, yakin ve ulasildi durumlari icin farkli haptic geri bildirim
- [x] Ekran okuyucu icin Semantics duyurulari
- [x] Gecmis tarama kayitlarini cihazda tutma
- [x] Offline-first yerel veri saklama

## 6. Teknik Mimari
- Framework: Flutter
- State: Provider
- Navigasyon: GoRouter
- Konum: geolocator
- Yerel kayit: shared_preferences
- Haptic ve a11y: Flutter services + SemanticsService

## 7. Erisilebilirlik Beyani
- [x] Ana eylemler buyuk butonlarla sunulur
- [x] Yuksek kontrastli tema kullanilir
- [x] Semantics duyurulari ile ekran okuyucu dostu geri bildirim saglanir
- [x] Metinler sade ve kisa tutulur
- [x] Kritik sonuc sadece renk ile degil, metin ve titresimle de iletilir

## 8. Gizlilik ve Guvenlik
- Konum verisi cihazdan disari gonderilmez
- Hedef ve gecmis kayitlari sadece yerel depolamada saklanir
- Sunucu entegrasyonu olmadigi icin varsayilan MVP tamamen cihaz ici calisir

## 9. Gelecek Asamalar
- Birden fazla hedef nokta ve favori listesi
- Pusula tabanli yon bilgisi
- Kamera ile tabela dogrulama
- Bakici ile paylasilabilen guvenli rota profilleri
