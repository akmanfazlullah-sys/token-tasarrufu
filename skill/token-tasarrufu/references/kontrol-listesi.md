# Token tüketimi azaltma kontrol listesi

## Oturum ve bağlam

- [ ] İlgisiz işler için yeni oturum aç (eski konuşma her mesajda tekrar gönderilir).
- [ ] Uzun oturumda `/compact` çalıştır; sıfırdan başlamak daha ucuzsa `/clear`.
- [ ] `CLAUDE.md` / `AGENTS.md` kısa: sadece komutlar, kurallar, tuzaklar. Roman/öykü yazma.
- [ ] Uzun araştırma sonucunu sohbete değil bir not dosyasına yaz (`NOTLAR.md`).
- [ ] Büyük dosyaları (`package-lock.json`, log, minified çıktı) sohbete hiç alma; gerekirse `Grep` ile içinden tek satır çek.
- [ ] `.claudeignore` veya benzeri dışlama ile üretilen klasörleri (`dist/`, `node_modules/`, `build/`) taramanın dışında tut.

## İstem (prompt) yazma

- [ ] Dosya yolu ve satır numarası ver: "`src/auth.ts:42` fonksiyonunda..." — aramaya gerek kalmasın.
- [ ] Kabul kriterini yaz: "testler geçsin, başka dosyaya dokunma, açıklama yazma".
- [ ] Tek mesajda birbiriyle ilgili işleri topla; 5 küçük istek için 5 mesaj atma.
- [ ] "Kısa cevap ver" / "sadece diff göster" gibi çıktı kısıtını baştan söyle.
- [ ] Uzun dosyayı yapıştırmak yerine yolunu söyle; yapıştırmak zorundaysan sadece ilgili parçayı yapıştır.

## Araç ve komut çıktıları

- [ ] Komutları daralt: `git log --oneline -5`, `git diff --stat`, `npm test -- --silent`, `| head -40`.
- [ ] Test/derleme çıktısında sadece hata satırlarını iste: `| grep -E "error|FAIL"`.
- [ ] Aynı dosyayı arka arkaya okumak yerine bir kez okuyup not al.
- [ ] Bağımsız aramaları tek mesajda paralel çalıştır.
- [ ] Model seçimi: basit düzeltmeler için küçük/hızlı model, karmaşık işler için büyük model (Claude Code'da `/model`).

## Ölçüm

- [ ] Claude Code: `/cost` ve `/context` ile maliyet ve bağlam doluluğunu gör.
- [ ] API kullanıyorsan yanıtın `usage` alanını (`input_tokens`, `output_tokens`, `cache_read_input_tokens`) logla.
- [ ] Değişiklikten sonra aynı görevi tekrar çalıştırıp token farkını karşılaştır.
