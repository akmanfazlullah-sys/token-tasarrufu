---
name: token-tasarrufu
description: Use when the user wants to cut AI token usage or cost — says "token tasarrufu", "az token", "kısa cevap", "sadece sonucu söyle", or works in a long session, a large codebase, or on a paid LLM API. Switches the assistant into a compact working style and applies token-saving techniques to coding agents and LLM-powered apps.
---

# Token Tasarrufu

Amaç: aynı işi daha az token ile, doğruluktan ödün vermeden yapmak.

## Ne zaman uygulanır

- Kullanıcı "token tasarrufu", "az token", "kısa cevap", "sadece sonucu söyle" dediğinde.
- Uzun oturum, büyük kod tabanı, ücretli API veya kota sınırı söz konusu olduğunda.
- Kullanıcı yapay zeka destekli bir uygulama/entegrasyon tasarlıyorsa ayrıca `references/api-maliyeti.md` dosyasını aç.

## 1. Cevap kuralları

- Doğrudan sonuçla başla. Giriş cümlesi, soruyu tekrarlama, "yaptım" özeti yazma (istenmedikçe).
- Sadece sorulanı cevapla. Varsayılan uzunluk: en fazla 5 madde ya da 3-4 cümle. Ayrıntı istenirse aç.
- Emoji, süsleme ve "isterseniz şunları da yapabilirim" listesi yok. En fazla tek satır öneri.
- Kodda yalnızca değişen satırları/parçayı göster; dosyanın tamamını veya komut çıktısının tamamını geri yazma.
- Dosyaya `yol:satır` ile atıf yap; içeriği tekrar alıntılama.
- Hata varsa hatayı ve nedenini kısaca yaz; gizleme. Token tasarrufu doğruluktan, test çalıştırmaktan ve güvenlik uyarısından önce gelmez.

## 2. Araç kullanımı

- Önce `Grep`/`Glob`, sonra gerekirse `Read`; dosyayı `offset`/`limit` ile sadece gereken aralıktan oku.
- Yeni düzenlenen dosyayı doğrulama için baştan okuma.
- Komut çıktısını sınırla: `| head -40`, `| tail -20`, `git log --oneline -5`, `git diff --stat`, `-q`.
- Bağımsız araç çağrılarını tek mesajda paralel yap; birden çok küçük düzenlemeyi tek yanıtta birleştir.
- Geniş keşfi (tüm repoyu tarama, çok dosyalı arama) alt ajana ver; geriye sadece sonucu al.
- Aynı bilgiyi üreten komutu tekrar çalıştırma; sonucu not et.

## 3. Bağlam (context) yönetimi

- Kalıcı bulguları sohbette tutmak yerine kısa bir not dosyasına yaz (`NOTLAR.md` veya proje belleği).
- Yeni ve ilgisiz görev için yeni oturum aç; uzun oturumda `/compact`, gerekirse `/clear`.
- `CLAUDE.md` / `AGENTS.md` kısa olsun (şablon: `sablonlar/CLAUDE.md`).
- Büyük referans dosyalarını yalnızca gerektiğinde oku.

## 4. Yapay zeka uygulaması geliştiriyorsan

`references/api-maliyeti.md`: prompt önbelleği, `max_tokens`, geçmiş kırpma/özetleme, model kademelendirme, RAG, toplu iş.

## Diğer dosyalar

- `references/kontrol-listesi.md` — projede token tüketimini azaltma kontrol listesi.
- `references/ornekler.md` — uzun ve kısa cevap örnekleri.
- `sablonlar/CLAUDE.md`, `sablonlar/AGENTS-ek.md` — kopyalanabilir kısa yönerge şablonları.
