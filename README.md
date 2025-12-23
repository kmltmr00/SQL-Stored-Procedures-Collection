# ⚙️ SQL Stored Procedures Collection

Bu depo (repository), gerçek hayat senaryolarında kullanılan **SQL Stored Procedure (Saklı Yordam)** örneklerini içermektedir. E-Ticaret veritabanı yönetimi için gerekli olan raporlama, veri girişi ve güncelleme otomasyonları T-SQL kullanılarak yazılmıştır.

## 🚀 Proje İçeriği ve Yetkinlikler

Bu koleksiyonda aşağıdaki veritabanı yetenekleri sergilenmiştir:

### 1. Raporlama ve Veri Analizi (Read)
- **Dinamik Raporlar:** Parametre olarak verilen tarih aralıklarına ve şehirlere göre ciro hesaplayan prosedürler.
- **Detaylı Analiz:** Müşteri bazlı sipariş geçmişi ve ürün detaylarını getiren JOIN yapıları.

### 2. Veri Manipülasyonu (DML)
- **Güvenli Veri Girişi (INSERT):** Kullanıcı kayıtlarını parametrelerle güvenli bir şekilde tabloya işleyen yapılar.
- **Otomatik Hesaplamalar (UPDATE):** Ürünlere yüzdelik zam yapma gibi matematiksel işlemleri veritabanı seviyesinde gerçekleştiren kodlar.

### 3. Veri Güvenliği ve Yönetimi
- **Soft Delete (Pasife Çekme):** Verileri kalıcı olarak silmek yerine, `Active/Passive` mantığıyla yöneterek veri kaybını önleyen "Soft Delete" mimarisi.

## 🛠️ Kullanılan Teknolojiler

- **Dil:** T-SQL (Transact-SQL)
- **Veritabanı:** MS SQL Server
- **Kavramlar:** `Stored Procedure`, `JOINs`, `CRUD Operations`, `Parameters`, `Soft Delete Logic`

---
*Bu prosedürler, veritabanı seviyesinde iş mantığı (Business Logic) kurma pratiği amacıyla yazılmıştır.*
