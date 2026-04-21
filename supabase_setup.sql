-- ============================================================
-- الخطوة 1: إنشاء جدول الرسائل
-- ============================================================
CREATE TABLE IF NOT EXISTS public.messages (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  from_user      TEXT NOT NULL,
  to_user        TEXT NOT NULL,
  text           TEXT NOT NULL DEFAULT '',
  audio_base64   TEXT,
  audio_duration INTEGER,
  created_at     TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================================
-- الخطوة 2: فهرس للأداء
-- ============================================================
CREATE INDEX IF NOT EXISTS messages_users_idx
  ON public.messages (from_user, to_user, created_at);

-- ============================================================
-- الخطوة 3: Realtime
-- ============================================================
ALTER TABLE public.messages REPLICA IDENTITY FULL;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_publication_tables
    WHERE pubname = 'supabase_realtime' AND tablename = 'messages'
  ) THEN
    ALTER PUBLICATION supabase_realtime ADD TABLE public.messages;
  END IF;
END $$;

-- ============================================================
-- الخطوة 4: Row Level Security
-- ============================================================
ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "read own messages" ON public.messages;
DROP POLICY IF EXISTS "insert own messages" ON public.messages;

-- أي مستخدم مسجّل يمكنه قراءة رسائله
CREATE POLICY "read own messages"
  ON public.messages FOR SELECT
  TO authenticated
  USING (
    from_user = split_part(auth.jwt()->>'email', '@', 1)
    OR
    to_user = split_part(auth.jwt()->>'email', '@', 1)
  );

-- أي مستخدم مسجّل يمكنه إرسال رسائل
CREATE POLICY "insert own messages"
  ON public.messages FOR INSERT
  TO authenticated
  WITH CHECK (
    from_user = split_part(auth.jwt()->>'email', '@', 1)
  );

-- ============================================================
-- تم! الآن أنشئ المستخدمين من:
-- Authentication > Users > Add user
-- استخدم أي email حقيقي + كلمة مرور
-- ============================================================
