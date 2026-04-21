# NeonChat — دليل الإعداد البسيط

## الخطوة 1 — إعداد Supabase

1. اذهب إلى https://supabase.com وسجّل أو ادخل
2. افتح مشروعك
3. اذهب إلى **Settings → API** وانسخ:
   - Project URL
   - anon public key

## الخطوة 2 — ملف .env

انسخ `.env.example` إلى `.env` وضع فيه البيانات:
```
VITE_SUPABASE_URL=https://XXXXXXXX.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

## الخطوة 3 — تشغيل SQL

اذهب إلى **SQL Editor** في Supabase، انسخ محتوى `supabase_setup.sql` والصقه واضغط Run.

## الخطوة 4 — تعطيل تأكيد البريد (مهم جداً!)

اذهب إلى:
**Authentication → Providers → Email**
وعطّل خيار **"Confirm email"** (اجعله OFF)

## الخطوة 5 — إنشاء المستخدمين

اذهب إلى **Authentication → Users → Add user**
- أدخل أي email حقيقي مثل: `ahmed@gmail.com`
- أدخل كلمة مرور
- فعّل "Auto Confirm User" ✅

## الخطوة 6 — تشغيل المشروع

```bash
npm install
npm run dev
```

## تسجيل الدخول

في شاشة Login:
- **البريد الإلكتروني:** نفس الـ email الذي أنشأته في Supabase (مثل `ahmed@gmail.com`)
- **كلمة المرور:** التي اخترتها

## إضافة مستخدمين جدد

من **Authentication → Users → Add user** في Supabase — بدون حدود.





























