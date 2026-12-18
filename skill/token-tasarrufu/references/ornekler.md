# Uzun ve kısa cevap örnekleri

## Örnek 1 — Basit soru

**Uzun (pahalı):**
> Harika bir soru! Şimdi size bu konuda detaylı bilgi vereceğim. Öncelikle belirtmek isterim ki... [250 kelime] ...Umarım bu açıklama yardımcı olmuştur! Başka bir konuda yardımcı olabilir miyim?

**Kısa:**
> `pnpm install` ile bağımlılıkları kur, ardından `pnpm dev` ile başlat.

## Örnek 2 — Hata ayıklama

**Uzun (pahalı):**
> Dosyayı inceledim ve sorunu buldum. `src/api.ts` dosyasının 12. satırında şöyle bir kod var: [dosyanın tamamı yapıştırılır] ... Bu hatanın nedeni şu: ... Düzelttim. İşte yeni dosyanın tamamı: [dosyanın tamamı] ... Ayrıca şunları da kontrol edebilirsiniz: 1) 2) 3) ...

**Kısa:**
> `src/api.ts:12` — `token` kapsam dışında, `user.token` olmalı. Düzeltildi, `npm test` geçti (12/12).

## Örnek 3 — Komut çıktısı

**Uzun (pahalı):** `npm test` çıktısının 400 satırını olduğu gibi yapıştırmak.

**Kısa:** `npm test 2>&1 | tail -15` ve sadece hata özeti.

## Örnek 4 — Araştırma

**Uzun (pahalı):** 30 dosyayı tek tek okuyup hepsinin içeriğini sohbete taşımak.

**Kısa:** Alt ajan `auth` modülünü tarar, geriye sadece "oturum yönetimi `src/auth/session.ts` içinde; 3 yerden çağrılıyor" sonucu döner.

## Örnek 5 — Kullanıcı istemi

**Uzun:** "Şu dosyayı incele, sorunları bul, düzelt, açıkla..." + dosyanın tamamı yapıştırılmış.

**Kısa:** "`src/auth.ts:40-80` arasında oturum süresi hatası var. Nedenini bul ve sadece düzeltmeyi yap. Açıklama yazma, testleri çalıştır."
