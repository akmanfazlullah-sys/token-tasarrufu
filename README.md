# token-tasarrufu

Yapay zeka ajanları (Claude Code, Codex vb.) ve LLM destekli uygulamalar için **token tüketimini en aza indirmeye** yönelik bir skill ve kısa rehber seti.

Skill devreye girdiğinde ajan:

- Giriş cümlesi, özet ve tekrar yazmadan doğrudan sonuçla başlar.
- Dosyanın tamamını veya komut çıktısını geri yazmaz; yalnızca değişen parçayı ve `yol:satır` bilgisini verir.
- Aramadan sonra dar aralıkla okur, komut çıktısını kısaltır, bağımsız işleri paralel yapar.
- Geniş taramayı alt ajana devreder, bağlamı not dosyasında tutar.
- LLM çağıran uygulama geliştiriliyorsa prompt önbelleği, `max_tokens`, geçmiş kırpma, model kademelendirme ve RAG tekniklerini uygular.

Test çalıştırmak, hataları bildirmek ve güvenlik uyarıları kısaltmadan muaftır.

## İçerik

```
skill/token-tasarrufu/
  SKILL.md                     # skill tanımı ve kurallar
  references/
    kontrol-listesi.md         # projede token azaltma kontrol listesi
    api-maliyeti.md            # LLM uygulamaları için maliyet düşürme teknikleri
    ornekler.md                # uzun/kısa cevap örnekleri
  sablonlar/
    CLAUDE.md                  # proje köküne konacak kısa yönerge şablonu
    AGENTS-ek.md               # AGENTS.md sonuna eklenecek kural bloğu
Kurulum.ps1                    # Windows kurulum betiği
```

## Kurulum

### Claude Code (Windows, PowerShell)

```powershell
.\Kurulum.ps1
```

Skill `~\.claude\skills\token-tasarrufu` klasörüne kopyalanır. Codex için de kurmak isterseniz:

```powershell
.\Kurulum.ps1 -Codex
```

Elle kurulum: `skill\token-tasarrufu` klasörünü `~\.claude\skills\token-tasarrufu` (veya `~\.codex\skills\token-tasarrufu`) olarak kopyalayın.

### Kullanım

Skill, "token tasarrufu", "az token", "kısa cevap", "sadece sonucu söyle" gibi ifadelerde ya da uzun oturum / büyük kod tabanı durumlarında kendiliğinden devreye girer. Kalıcı olarak uygulamak için `sablonlar\AGENTS-ek.md` bloğunu projenin `CLAUDE.md` / `AGENTS.md` dosyasına ekleyin.

## GitHub'a yükleme

```bash
git remote add origin https://github.com/<kullanici>/token-tasarrufu.git
git branch -M main
git push -u origin main
```

## Lisans

[MIT](LICENSE)
