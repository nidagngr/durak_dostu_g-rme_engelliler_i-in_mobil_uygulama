# Durak Dostu
> Gorme engelli kullanicilar icin hedef noktaya yaklasmayi GPS, titresim ve ekran okuyucu duyurulariyla hissettiren mobil yardimci.

Hazirlayan: Nidasu Güngörmüş

[![Flutter](https://img.shields.io/badge/Flutter-3.x-blue)]()
[![a11y](https://img.shields.io/badge/a11y-Semantics%20Ready-green)]()
[![Offline](https://img.shields.io/badge/offline-local%20storage-orange)]()

## Neden Bu Uygulama?
Genel navigasyon uygulamalari rota cizer ama son metre problemini her zaman cozmez. Gorme engelli bir kullanici icin belirli bir durak, bina kapisi ya da kampus girisini kacirmamak kritik olabilir. Durak Dostu, tek bir hedef noktaya odaklanip yaklastikca titresim ve ekran okuyucu duyurusu veren hafif bir mobil cozum sunar.

## Ozellikler
- GPS ile mevcut konumu hedef nokta olarak kaydetme
- Tek dokunusla hedefe uzaklik olcme
- Uzak, yakin ve varis durumlari icin farkli haptic geri bildirim
- Ekran okuyucuya otomatik durum duyurusu
- Gecmis tarama notlarini cihazda saklama
- Offline-first calisma mantigi

## Hafta Ispat Tablosu
| Hafta | Konu | Projedeki Yeri | Dosya |
|-------|------|----------------|-------|
| 2 | StatefulWidget | Ana ekran akislari | `lib/screens/dashboard_screen.dart` |
| 3 | Layout / a11y | Buyuk butonlar, semantik etiketler | `lib/screens/dashboard_screen.dart` |
| 4 | GoRouter | Ana ekran, gecmis ve ayarlar gecisi | `lib/router.dart` |
| 5 | Provider | Uygulama durumu ve hedef yonetimi | `lib/providers/safety_provider.dart` |
| 7 | Local storage | Tarama gecmisi ve hedef saklama | `lib/services/storage_service.dart` |
| 8 | Offline-first | Tum verilerin cihaz ici saklanmasi | `lib/services/storage_service.dart` |
| 9 | Konum / izin | Anlik GPS ile hedef uzakligi olcumu | `lib/services/location_service.dart` |
| 9 | Haptic / cihaz ozellikleri | Duruma gore titresim geri bildirimi | `lib/providers/safety_provider.dart` |

## Kurulum
```bash
flutter pub get
flutter run
```

## Ekranlar
- Ana ekran: hedef kaydetme, uzaklik olcme ve titresimli yon sinyali
- Gecmis: onceki taramalar ve ortam notlari
- Ayarlar: hedef adi ve uyari yaricapi

## Kullanici Arastirmasi
Taslak gorusme notlari ve doldurulmasi gereken alanlar: [docs/user-research.md](./docs/user-research.md)

## PRD
Tam urun belgesi: [PRD.md](./PRD.md)

## Dikkat
Bu repoda gercek kullanici gorusmeleri ve demo GIF henuz yer tutucu durumundadir. Final teslimden once bunlarin gercek verilerle tamamlanmasi gerekir.
