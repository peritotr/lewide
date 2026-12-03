<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/banner-dark.svg">
  <img src="docs/assets/banner-light.svg" width="100%" alt="LewIDE — her veritabanı için açık kaynaklı masaüstü istemcisi: PostgreSQL, MySQL, SQLite, SQL Server, ClickHouse, DuckDB, Redis, MongoDB, Qdrant ve Neo4j">
</picture>

<h3>Çalıştığın tüm veritabanları için tek, ücretsiz ve açık kaynaklı uygulama.</h3>

[![CI](https://github.com/peritotr/lewide/actions/workflows/ci.yml/badge.svg)](https://github.com/peritotr/lewide/actions/workflows/ci.yml)
[![Lisans: MIT veya Apache-2.0](https://img.shields.io/badge/lisans-MIT%20%7C%20Apache--2.0-416180)](#lisans)
[![Platformlar](https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20Linux-masa%C3%BCst%C3%BC-5980a6)](#kurulum)
[![GitHub yıldızları](https://img.shields.io/github/stars/peritotr/lewide?style=flat&color=e0b46a)](https://github.com/peritotr/lewide/stargazers)

[Özellikler](#özellikler) · [Veritabanları](#desteklenen-veritabanları) · [Kurulum](#kurulum) · [Yol haritası](ROADMAP.md) · [Katkı](CONTRIBUTING.md) · [English](README.md)

</div>

**LewIDE**, macOS, Windows ve Linux için ücretsiz ve açık kaynaklı bir
**veritabanı istemcisi ve SQL editörüdür**. İlişkisel veritabanlarını, doküman
depolarını, anahtar-değer depolarını, vektör ve graf veritabanlarını tek bir
hızlı masaüstü uygulamasında açar. İçindeki **yapay zekâ asistanı şemanı
okur, verini asla görmez**. DBeaver, TablePlus, Navicat, DataGrip, MongoDB
Compass, RedisInsight ve Neo4j Browser arasında gidip geliyorsan, LewIDE
hepsini tek yerde toplar.

<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/demo-dark.webp">
  <img src="docs/assets/demo-light.webp" width="100%" alt="LewIDE turu: SQL editörü ve sonuçlar, yapay zekâ asistanı, tablo verisi, tablo yapısı, Redis anahtarları, MongoDB dokümanları, Qdrant vektör araması ve Neo4j grafiği">
</picture>
</div>

## Özellikler

| | |
|---|---|
| 🗂️ **Her tür veritabanı** | SQL, doküman, anahtar-değer, vektör ve graf; her biri kendine uygun bir görünümde: veri tablosu, doküman ağacı, anahtar tarayıcı, vektör araması, graf tuvali. |
| ✍️ **Gerçek bir SQL editörü** | Tablolarına göre renklendirme ve tamamlama, imleçteki ifadeyi ya da hepsini çalıştırma, hatanın tam yerini gösterme, sorgu planları, biçimlendirme, kayıtlı sorgular. |
| 🛡️ **Güvenle düzenleme** | Değişiklikler sen uygulayana kadar bekler ve tek transaction'da uygulanır; SQL önce gösterilir. Production bağlantısı her yerde işaretlidir ve her yazmadan önce onay ister. |
| 🧱 **Bir bakışta yapı** | Sütunlar, indeksler, iki yönlü yabancı anahtarlar, tetikleyiciler ve DDL; sütunları ALTER TABLE yazmadan değiştir. |
| 🤖 **Verine saygılı yapay zekâ** | Sorguları Anthropic, OpenAI, Gemini ya da Ollama dahil OpenAI uyumlu herhangi bir sunucuyla açıkla, incele, iyileştir. Yalnızca tablo ve sütun adları gönderilir; ne gittiğini görebilirsin. |
| 🔐 **Güvenli bağlantılar** | Parolalar dosyada değil, sistemin anahtar zincirinde. Her ağ veritabanı için SSH tüneli ve TLS. |
| 📦 **İçe ve dışa aktarma** | CSV, JSON ve Excel içe aktarma (sütun eşleme, önizleme, sığmayan satırların raporu); CSV, JSON, Excel ya da SQL olarak dışa aktarma. |
| 🌍 **Senin için** | Türkçe ve İngilizce, açık ve koyu tema, MIT / Apache-2.0. Hesap yok, telemetri yok. |

## Desteklenen veritabanları

PostgreSQL, CockroachDB, YugabyteDB, TimescaleDB, MySQL, MariaDB, TiDB, SQLite, Microsoft SQL Server,
ClickHouse, DuckDB (sunucusuz, uygulamanın içinde), InfluxDB 3, Redis, Valkey, MongoDB, Couchbase, Qdrant, Milvus, pgvector, Elasticsearch, OpenSearch ve Neo4j.
Ayrıntılar için [İngilizce README](README.md#supported-databases), sıradakiler
için [yol haritası](ROADMAP.md).

## Kurulum

Sistemine uygun kurulum dosyasını
**[son sürümden](https://github.com/peritotr/lewide/releases/latest)** indir:

| Sistem | Dosya |
|---|---|
| macOS, Apple silicon (M1 ve sonrası) | `LewIDE_…_aarch64.dmg` |
| macOS, Intel | `LewIDE_…_x64.dmg` |
| Windows 10 ve 11 | `LewIDE_…_x64-setup.exe` ya da `.msi` |
| Linux | `.AppImage` (her dağıtım), `.deb` (Debian, Ubuntu) ya da `.rpm` (Fedora, openSUSE) |

macOS'ta 0.3.0'dan sonraki sürümler Developer ID sertifikasıyla imzalı ve Apple
tarafından notarize edilmiş, bu yüzden uyarısız açılır. Windows kurulum dosyaları
henüz kod imzalı değil (yakında), 0.3.0 ve önceki macOS sürümleri de imzalı değil;
bu yüzden onların ilk açılışında uyarı çıkar:

- **macOS:** uygulamayı bir kez aç, sonra Sistem Ayarları → Gizlilik ve Güvenlik'te **Yine de Aç**'ı seç.
- **Windows:** SmartScreen "Windows bilgisayarınızı korudu" der; **Ek bilgi → Yine de çalıştır**'ı seç.

Yeni sürümlerden haberdar olmak için depoya ⭐ yıldız ver ya da izlemeye al.

### Kaynaktan derleme

```bash
git clone https://github.com/peritotr/lewide.git
cd lewide
pnpm install
pnpm tauri build      # ya da hemen çalıştırmak için `pnpm tauri dev`
```

Gerekenler: [Rust](https://rustup.rs), [Node.js](https://nodejs.org) 22,
[pnpm](https://pnpm.io) ve sistemine göre [Tauri gereksinimleri](https://tauri.app/start/prerequisites/).
Ayrıntılar [CONTRIBUTING.md](CONTRIBUTING.md) dosyasında.

## Sık sorulanlar

**Ücretsiz mi?** Evet, tamamen; MIT veya Apache-2.0 lisanslı. Ücretli sürüm
ya da hesap yok.

**Yapay zekâ asistanı verimi görüyor mu?** Hayır. Yalnızca tablo ve sütunların
adları ve türleri gönderilir, satırlar asla; neyin gittiğini önceden
görebilirsin. Kendi API anahtarını ya da Ollama ile yerel bir modeli kullanırsın.

**Parolalarım nerede tutuluyor?** İşletim sisteminin anahtar zincirinde.

**Production veritabanında güvenli mi?** Bağlantıyı Production olarak işaretle:
pencere bunu gösterir ve her değişiklik önce onay ister.

## Lisans

LewIDE, tercihine göre [Apache License 2.0](LICENSE-APACHE) ya da
[MIT](LICENSE-MIT) lisansıyla kullanılabilir.
