# Ödeme Takibim v6 Cloud — test sürümü
Mevcut Supabase projesi ve hesapları kullanılır. Eski payment_items ve localStorage okunmaz. Her hesap boş başlar. JSON yedek geri yükleme isteğe bağlıdır.
1. Supabase SQL Editor'da supabase-v6.sql çalıştır.
2. GitHub'da main dışında v6-cloud adlı dal oluştur. Paket içindeki dist klasörü ve vercel.json dosyasını dalın köküne yükle. Mevcut main dalını değiştirme.
3. Vercel Preview dağıtımını aç. Gerekirse Output Directory dist ve Framework Other seç. Mevcut Production ayarını değiştirme. Mevcut hesapla giriş yap.
4. Ödeme ekle/düzenle/sil, kısmi ödeme, taksit, Excel, yedek, iki hesap ve iki cihaz testleri yap. Diğer cihazda Verileri yenile kullan. Aynı anda düzenleme çakışırsa kayıt reddedilir; formu kapatıp yenile.
5. Testler başarılı olmadan main ile birleştirme.
Canlı Supabase ve tarayıcı testi yapılmadı. Orijinal eski düzeltme öncesi yerel yedek düğmesi kullanılmaz; normal JSON yedek korunur.
