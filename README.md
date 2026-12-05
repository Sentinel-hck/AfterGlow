<p align="center">
  <img src="afterglow.png" width="140" alt="Afterglow logo">
</p>

<h1 align="center">Afterglow</h1>

<p align="center">
  Neon animasyonlu, Türkçe masaüstü müzik çalar.<br>
  Şarkıları <b>indirmeden</b> internetten akıtır, senkron şarkı sözlerini gösterir ve müziğin ritmine göre hareket eden bir görsel sahne sunar.
</p>

<!-- Buraya kendi ekran görüntülerini ekle: screenshots/ klasörüne koyup şöyle bağla:
<p align="center"><img src="screenshots/ana-ekran.png" width="48%"> <img src="screenshots/oynatici.png" width="48%"></p>
-->

## ⬇️ İndir (Windows)

Hazır `Afterglow.exe` için [**Releases**](../../releases) sayfasına bak. Kurulum gerekmez, çift tıklayıp çalıştır.

> Windows "Bilinmeyen yayıncı" uyarısı verebilir: **Daha fazla bilgi → Yine de çalıştır**. Kaynak kod açıktır, istersen aşağıdaki adımlarla kendin de derleyebilirsin.

## ✨ Özellikler

- 🔍 İnternetten ara ve indirmeden çal (yt-dlp ile akış)
- 📁 Bilgisayardaki müzik klasörlerini ekle
- 📝 Senkron şarkı sözleri (LRCLIB), yerel şarkılar için `.lrc` desteği
- 🎵 Müziğin gerçek sesine tepki veren halka ve spektrum animasyonu (PyQt6 6.8+ ve numpy ile)
- 💿 Dönen albüm kapağı, kapaktan türetilen bulanık arka planlar
- 🗂️ Çalma listeleri, liste fotoğrafları, son çalınanlar ve en çok dinlenenler
- 📊 Dinleme özeti (haftalık / aylık)
- 🖼️ Resim, GIF veya video arka plan; yağmur, kar, ateş böceği, neon çizgi efektleri
- 🎨 Renk temaları
- 🔀 Şarkılar arası yumuşak geçiş (crossfade)
- 🗗 Oyun oynarken köşede duran, boyutu ayarlanabilir mini oynatıcı (şarkı sözlü)
- 🧺 Pencereyi kapatınca sistem tepsisine küçülür, müzik çalmaya devam eder
- 🐢 Eski bilgisayarlar için isteğe bağlı düşük donanım modu

## 🚀 Kaynak koddan çalıştırma

Python 3.10 veya üstü gerekir.

```bash
pip install -r requirements.txt
python afterglow.py
```

## 🪟 Windows için exe oluşturma

`afterglow.py`, `afterglow.ico` ve `exe_yap.bat` aynı klasörde olsun, `exe_yap.bat` dosyasına çift tıkla. İşlem bitince `dist` klasöründe `Afterglow.exe` oluşur.

## 🎮 Kullanım ipuçları

- Üstteki kutudan şarkı ara, sonuçlardan birine tıkla. Satırın sağındaki **+** ile listeye ekle.
- **Boşluk**: oynat/durdur, **← →**: 5 saniye sar, **F11**: tam ekran.
- **🗗** butonu mini oynatıcıyı açar. Mini oynatıcıdaki **⚙** ile (ya da Ctrl + fare tekerleği ile) boyutu değiştirebilirsin.
- **✨ Efekt** menüsünden efektleri, yumuşak geçişi ve düşük donanım modunu ayarla.
- Oyun açıkken mini oynatıcının görünmesi için oyunu pencereli tam ekran (borderless) modunda aç.
- Uygulamayı X ile kapatınca tepsiye küçülür. Tamamen kapatmak için tepsi simgesine sağ tıkla → **Çıkış**.

## 🛠️ Sorun giderme

- **Akış çalışmıyor / arama hata veriyor:** `pip install -U yt-dlp` ile yt-dlp'yi güncelle. YouTube sık değiştiği için eski sürümler bozulabilir.
- **Animasyon ses ritmine uymuyor:** `pip install -U PyQt6 numpy` ile PyQt6'nın 6.8 veya üstü olduğundan emin ol. Aksi halde animasyon simüle edilir.
- **Bilgisayar kasıyor:** **✨ Efekt → Düşük donanım modu**'nu aç. Video arka plan kullanıyorsan videoyu 720p / 30 fps / H.264 olarak küçültmen önerilir.

## 🇬🇧 In short (English)

Afterglow is a neon, animated desktop music player built with PyQt6. It streams music without downloading (via yt-dlp), shows synced lyrics (LRCLIB), reacts to the audio with a spectrum ring, supports playlists with cover photos, themes, wallpapers (image/GIF/video), visual effects, crossfade, a resizable always-on-top mini player, and a low-spec mode for older PCs.
Run from source: `pip install -r requirements.txt` then `python afterglow.py`. A prebuilt Windows exe is available under **Releases**.

## ⚖️ Notlar

- Bu proje kişisel ve eğitim amaçlıdır. Müzik akışı `yt-dlp` ile yapılır; içeriklerin kullanımı ilgili platformun hizmet şartlarına tabidir ve sorumluluk kullanıcıya aittir.
- Şarkı sözleri [LRCLIB](https://lrclib.net) üzerinden gelir. Albüm kapakları ilgili platformlardan görüntülenir, depoya dahil değildir.
- Uygulama verileri (listeler, ayarlar, kapak önbelleği) kullanıcı klasöründeki `.afterglow` dizininde tutulur.

## 🙏 Teşekkürler

- Tasarım fikri için GitHub'daki **Mineradio** projesinden ilham alınmıştır (kodu kopyalanmamıştır).
- [PyQt6](https://www.riverbankcomputing.com/software/pyqt/), [yt-dlp](https://github.com/yt-dlp/yt-dlp), [LRCLIB](https://lrclib.net), [NumPy](https://numpy.org)

## 📄 Lisans

[GPL-3.0](LICENSE). PyQt6 GPL lisanslı olduğu için proje de GPL-3.0 ile paylaşılmaktadır.
