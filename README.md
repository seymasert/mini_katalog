# 🛍️ TeknoVitrin — Mini Katalog Uygulaması

Flutter ile geliştirilmiş, teknoloji ürünlerini listeleyen, ürün detaylarını gösteren ve basit bir sepet simülasyonu içeren mobil katalog uygulaması.

> Mobil Uygulama Geliştirme (Flutter) Eğitimi — Proje Çıktısı

## Kısa Açıklama

Uygulama açıldığında ürünler yerel bir JSON dosyasından (`assets/data/products.json`) okunur ve model sınıfına dönüştürülerek **GridView** içinde kart yapısıyla listelenir. Kullanıcı ürünleri arayabilir, kategoriye göre filtreleyebilir, bir ürüne dokunarak **detay sayfasına** geçebilir ve ürünleri **sepete** ekleyebilir.

## Ekran Görüntüleri

| Ana Sayfa | Ürün Detayı | Sepet |
|---|---|---|
| ![Ana Sayfa](docs/screenshots/1-ana-sayfa.png) | ![Detay](docs/screenshots/2-detay.png) | ![Sepet](docs/screenshots/3-sepet.png) |

Ürün listesinin devamı (GridView):

<img src="docs/screenshots/1-ana-sayfa-devam.png" width="300" alt="Ürün listesi devamı">

## Özellikler

- Ana sayfa: banner görseli, arama kutusu, kategori filtreleri (ChoiceChip)
- **GridView.builder** ile kart tabanlı ürün listesi
- **Named Routes** ve **Route Arguments** ile ürün detay sayfasına veri taşıma
- Hero animasyonlu ürün görseli geçişi
- Sepet simülasyonu: ekleme, adet artırma/azaltma, toplam tutar (**ListView.builder**)
- AppBar'da sepet rozeti (Badge) ile anlık **state güncellemesi**
- **Model sınıfı** (`Product`) ve `fromJson` / `toJson` dönüşümü
- **Asset yönetimi**: görseller `Image.asset` ile, veriler JSON dosyasından

## Kullanılan Teknolojiler

- Flutter SDK: **3.50.3 (stable)**
- Dart SDK: 3.14.3
- Paketler: yalnızca `material.dart` (ekstra paket kullanılmadı)

## Çalıştırma Adımları

1. Repoyu klonlayın:
   ```bash
   git clone https://github.com/seymasert/mini_katalog.git
   cd mini_katalog
   ```
2. Bağımlılıkları yükleyin:
   ```bash
   flutter pub get
   ```
3. Android emülatörü başlatın veya fiziksel cihaz bağlayın, ardından:
   ```bash
   flutter run
   ```

## Proje Klasör Yapısı

```
lib/
├── main.dart                     # Uygulama girişi, tema ve named routes
├── models/product.dart           # Ürün model sınıfı (fromJson/toJson)
├── services/product_service.dart # JSON verisini okuyan servis
├── state/cart.dart               # Sepet state yönetimi (ChangeNotifier)
├── screens/
│   ├── home_screen.dart          # Ana sayfa + GridView
│   ├── product_detail_screen.dart# Ürün detayı (Route Arguments)
│   └── cart_screen.dart          # Sepet (ListView.builder)
└── widgets/
    ├── product_card.dart         # Ürün kartı
    └── cart_button.dart          # Rozetli sepet butonu
assets/
├── images/                       # Ürün ve banner görselleri
└── data/products.json            # Ürün verileri (API simülasyonu)
```

---
Geliştiren: **Şeyma Sert**
