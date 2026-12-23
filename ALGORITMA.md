# Proje 6: Kişisel Gelir-Gider Bütçe Takip Ekranı (Flutter & Dart)

## 1. Girdi -İşlem - Çıktı (IPO) Tablosu

| Girdiler (Input) | İşlemler (Process) | Çıktılar (Output) |
| :--- | :--- | :--- |
| İşlem Başlığı ('String')<br>Tutar ('double')<br>İşlem Türü ('Gelir' veya 'Gider') | 1. Giriş boş veya tutar '<= 0' ise 'Snackbar' uyarısı göster.<br>2. Gelir ise bakiyeden düş.<br>3. 'setState()' ile ekranı anında güncelle ve işlem geçmişi listesine kart ekle. | Canlı Toplam Bakiye Kartı ve<br>Renkli Gelir/Gider İşlem Listesi |

## 2. Türkçe Sözde Kod (Pseudocode)
1. BAŞLA
2. 'toplamBakiye = 0.0' ve boş bir 'islemler' listesi tanımla.
3. Kullanıcı başlık, tutar girer ve "Gelir Ekle" veya "Gider Ekle" butonuna basar.
4. EĞER başlık boş veya tutar '<= 0' İSE: Ekranda uyarı göster.
5. DEĞİLSE:
5.1. 'setState()' içinde:
     - İşlem "Gelir" ise 'toplamBakiye += tutar'
     - İşlem "Gider" ise 'toplamBakiye -= tutar'
     - Yeni işlemi listenin en başına ekle.
6. Arayüzü güncel bakiye ve listeyle yeniden çiz.
7. BİTİR

## 3.Mermaid Akış Diyagramı
'''mermaid
flowchard TD
    A([Uygulama Açıldı]) --> B[/Başlık ve Tutar Gir/]
    B --> C{Gelir mi Gider mi?}
    C -- Gelir --> D[toplamBakiye += tutar]
    C -- Gider --> D[toplamBakiye -= tutar]
    D --> F[Listeye Yeşil Kart Ekle]
    E --> G[Listeye Kırmızı Kart Ekle]
    F --> H[setState: Ekranı Güncelle]
    G --> H
'''

