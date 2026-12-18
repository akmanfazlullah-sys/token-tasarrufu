<!-- AGENTS.md veya CLAUDE.md dosyasının sonuna ekleyin (Codex / Claude Code). -->

## Token tasarrufu kuralları

- Doğrudan sonuçla başla; giriş cümlesi, özet ve tekrar yok. Varsayılan cevap en fazla 5 madde.
- Kodda yalnızca değişen parçayı göster; dosyanın tamamını veya komut çıktısını geri yazma.
- Dosyayı okumadan önce `Grep`/`Glob`; `Read` çağrısında `offset`/`limit` kullan. Düzenlenen dosyayı baştan okuma.
- Komut çıktısını kısalt (`| head`, `| tail`, `--oneline`, `--stat`). Bağımsız çağrıları paralel yap.
- Geniş taramayı alt ajana ver; yalnızca sonucu al.
- Testleri atlamak yasak; hata ve güvenlik uyarısı kısaltılmaz.
