# Ödeme Takibim — Supabase bağlantılı sürüm

- `js/config.js` içinde Project URL ve Publishable key yapılandırılmıştır.
- Project URL `/rest/v1/` eki olmadan `https://gdrmikqxjqxfcgdremyj.supabase.co` biçimindedir.
- Publishable key tarayıcıda kullanılmak için tasarlanmıştır. Secret/service_role anahtarı kullanmayın.
- `supabase/schema.sql` içindeki SQL (özellikle `user_id` için `default auth.uid()`) Supabase SQL Editor'da çalıştırılmalıdır.
- Authentication > URL Configuration bölümünde yayına alacağınız domaini Site URL ve Redirect URLs alanlarına ekleyin.
- Klasörü Vercel gibi statik hosting'e yayınlayın. `index.html` dosyasını doğrudan file:// ile açmak yerine localhost veya yayın URL'si kullanın.
- E-posta doğrulaması açıksa kayıt sonrası e-postadaki bağlantıya tıklayın.

RLS politikaları her kullanıcıya yalnızca `auth.uid() = user_id` olan kayıtları gösterir. Yayına almadan önce iki ayrı test hesabıyla veri ayrımını test edin.
