-- 2026-12-15 題庫內容改成「有效授權碼」才能讀（防止用公開 anon key 直接整批下載題庫）
--
-- 之前：questions / chapters / sections / levels / mnemonic_cards / course
--       的 select policy 是 using (true)（questions 為 reviewed = true），
--       任何人拿網頁裡公開的 anon key 就能 curl 出全部題目、答案、解析。
-- 之後：請求必須帶 x-lk-key 標頭，且該授權碼存在、啟用中、未到期；
--       後台管理員（is_exam_admin()）照常可讀。
--
-- 前端不用改：新版前端（2026-11-25 起）在 getSession() / 登入 / 報名後都會帶
-- x-lk-key，題庫只在登入後的頁面才載入。沒帶或帶了失效的授權碼 → 回傳空陣列。
--
-- 回滾：本檔最下方

create or replace function public.lk_request_key_valid()
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.license_keys
     where id = public.lk_request_key()
       and is_active = true
       and (expires_at is null or expires_at > now())
  )
$$;
revoke all on function public.lk_request_key_valid() from public;
grant execute on function public.lk_request_key_valid() to anon, authenticated;

-- (select ...) 包起來，讓 Postgres 每個查詢只算一次，不會每一列都查 license_keys
drop policy if exists "content readable by anon" on public.questions;
drop policy if exists content_read_licensed on public.questions;
create policy content_read_licensed on public.questions for select to anon, authenticated
  using ((select public.is_exam_admin())
         or (reviewed = true and (select public.lk_request_key_valid())));

drop policy if exists "content readable by anon" on public.mnemonic_cards;
drop policy if exists content_read_licensed on public.mnemonic_cards;
create policy content_read_licensed on public.mnemonic_cards for select to anon, authenticated
  using ((select public.is_exam_admin())
         or (approved = true and (select public.lk_request_key_valid())));

do $$
declare t text;
begin
  foreach t in array array['sections', 'levels', 'chapters', 'course'] loop
    execute format('drop policy if exists "content readable by anon" on public.%I', t);
    execute format('drop policy if exists content_read_licensed on public.%I', t);
    execute format('create policy content_read_licensed on public.%I for select to anon, authenticated
                      using ((select public.is_exam_admin()) or (select public.lk_request_key_valid()))', t);
  end loop;
end $$;

-- ── 驗證（套用後用學員端 anon key 測）────────────────────────────
-- 1. 不帶 x-lk-key：GET /rest/v1/questions?select=id  → []
-- 2. 帶亂打的 uuid：                                    → []
-- 3. 帶有效授權碼 id：                                  → 303 筆（與套用前相同）
-- 4. 正式站手機實測：已登入學員重新整理 → 題目、關卡、口訣卡都正常

-- ── 回滾（出問題時整段貼到 SQL Editor 執行）──────────────────────
-- do $$
-- declare t text;
-- begin
--   foreach t in array array['questions','mnemonic_cards','sections','levels','chapters','course'] loop
--     execute format('drop policy if exists content_read_licensed on public.%I', t);
--   end loop;
-- end $$;
-- create policy "content readable by anon" on public.questions for select using (reviewed = true);
-- create policy "content readable by anon" on public.mnemonic_cards for select using (approved = true);
-- create policy "content readable by anon" on public.sections for select using (true);
-- create policy "content readable by anon" on public.levels for select using (true);
-- create policy "content readable by anon" on public.chapters for select using (true);
-- create policy "content readable by anon" on public.course for select using (true);
