-- Mevcut payment_items tablosuna yeni kayıtlarda oturum açmış kullanıcının ID'sini otomatik ata.
-- Daha önce tabloyu ve RLS politikalarını oluşturduysan yalnızca bu sorguyu çalıştır.
alter table public.payment_items alter column user_id set default auth.uid();
