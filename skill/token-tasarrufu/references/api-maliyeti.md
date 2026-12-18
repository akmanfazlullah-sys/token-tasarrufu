# Yapay zeka uygulamalarında token maliyetini azaltma

Kod yazarken değil, **LLM çağıran bir uygulama geliştirirken** uygulanır.

## 1. Çıktıyı sınırla

- Her çağrıda `max_tokens` ver; varsayılan açık uçlu bırakma.
- Modelden yalnızca istenen formatı döndürmesini iste (JSON şeması / yapılandırılmış çıktı); açıklama, giriş-çıkış cümlesi ürettirme.
- "Kısa, madde madde, en fazla N kelime" kuralını sistem istemine yaz.

## 2. Girdiyi küçült

- **Prompt önbelleği:** Değişmeyen uzun kısımları (sistem istemi, araç tanımları, sabit belgeler) başa koy ve sağlayıcının cache mekanizmasını aç (Anthropic: `cache_control`, OpenAI: otomatik önek önbelleği). Sıralama: `sabit bağlam → önbelleklenebilir → değişen kullanıcı girdisi`.
- **Geçmişi kırp:** Sadece son N turu gönder; eski turları bir özetle değiştir. Özet eşiği aşınca (örn. 10 tur) yenile.
- **RAG / embeddings:** Tüm dokümanları isteme gömmek yerine benzerlik aramasıyla en iyi 3-5 parçayı gönder.
- **Araç çıktısını kıs:** Arama sonucu, API yanıtı, dosya içeriği gibi araç sonuçlarını ilk çağrıya yazmadan önce kırp/özetle (`head`, alan seçimi, `max_length`).
- **Gereksiz tekrarı sil:** Aynı talimatı sistem isteminde ve kullanıcı mesajında iki kez yazma.

## 3. Model kademelendirme

- Sınıflandırma, etiketleme, basit özet, çeviri → küçük/hızlı model.
- Yalnızca karmaşık akıl yürütme ve son kalite adımı → büyük model.
- Bir isteği önce küçük modele dene; yetersizse büyüğe yükselt (fallback).

## 4. Toplu ve tekrarlayan işler

- Bağımsız çok sayıda isteği toplu iş (batch) API'siyle gönder — genelde ~%50 indirim.
- Aynı girdi tekrar geliyorsa uygulama seviyesinde önbellekle (kısa TTL'li bellek/Redis); aynı soruya iki kez ödeme yapma.
- Çıktıyı bir kez üret, veritabanına sakla; şablon ve önceden hesaplanmış cevaplar kullan.

## 5. Ölç ve doğrula

- Her istekte `usage` alanını logla: girdi, çıktı, önbellekten okunan token sayısı.
- Maliyeti özellik bazında izle; en pahalı 3 akışı bulup önce onları optimize et.
- Optimizasyon sonrası kalite testlerini çalıştır; kısaltma doğruluğu bozmadıysa kalsın.
