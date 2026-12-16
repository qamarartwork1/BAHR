-- ============================================================
-- بحر — نظام المتجر: schema + بيانات المحلات المعروضة (٣ محلات)
-- شغّله في Supabase → SQL Editor مرة واحدة. كل سطر محمي بـ«لو موجود متكررش».
-- ============================================================

alter table public.merchants add column if not exists area       text;
alter table public.merchants add column if not exists whatsapp   text;
alter table public.merchants add column if not exists hours      text;
alter table public.merchants add column if not exists page_url   text;
alter table public.products  add column if not exists price_note text;
alter table public.products  add column if not exists updated_at timestamptz default now();

create or replace view public.store_products as
select p.id, p.name, p.category, p.price_egp, p.price_note, p.unit, p.description,
       p.image_path, p.stock, p.active,
       m.id as merchant_id, m.name as merchant_name, m.area, m.phone, m.whatsapp,
       m.hours, m.address
from public.products p
join public.merchants m on m.id = p.merchant_id
where p.active;
grant select on public.store_products to anon, authenticated;

begin;
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'محل عماد بحرية', '01225721432', 'ش الطبيبي — بجوار معهد عبد الغفار — الأستناوي، الورديان', 'approved', 'الورديان', '01225721432', null
where not exists (select 1 from public.merchants m where m.name = 'محل عماد بحرية');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'فهد البحار للوازم الصيد والطعوم', '01004090920', '18 ش نجيب البستاني من ش الجلاء (تاني الرمل/فكتوريا)', 'approved', 'تاني الرمل', '01004090920', null
where not exists (select 1 from public.merchants m where m.name = 'فهد البحار للوازم الصيد والطعوم');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'مدمن صيد', '01278829101', 'البوابة 8، ش فضة، العجمي', 'approved', 'العجمي', '01278829101', null
where not exists (select 1 from public.merchants m where m.name = 'مدمن صيد');
commit;

begin;
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'عرض مكنتين Polo + Shimano', 'gear', m.id, 1999, 0, 'عرض', null, true, false
from public.merchants m
where m.name = 'محل عماد بحرية'
  and not exists (select 1 from public.products x where x.name = 'عرض مكنتين Polo + Shimano' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'بوصة Bahria Tiger ٩', 'gear', m.id, 1230, 0, null, null, true, false
from public.merchants m
where m.name = 'محل عماد بحرية'
  and not exists (select 1 from public.products x where x.name = 'بوصة Bahria Tiger ٩' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'بوصة Bahria Tiger ١٠', 'gear', m.id, 1400, 0, null, null, true, false
from public.merchants m
where m.name = 'محل عماد بحرية'
  and not exists (select 1 from public.products x where x.name = 'بوصة Bahria Tiger ١٠' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'سنون صيد Orca', 'gear', m.id, 30, 0, null, null, true, false
from public.merchants m
where m.name = 'محل عماد بحرية'
  and not exists (select 1 from public.products x where x.name = 'سنون صيد Orca' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'غطاء رأس شتوي', 'gear', m.id, 60, 0, null, null, true, false
from public.merchants m
where m.name = 'محل عماد بحرية'
  and not exists (select 1 from public.products x where x.name = 'غطاء رأس شتوي' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'شنطة صيد بحرية', 'gear', m.id, null, 0, null, null, true, false
from public.merchants m
where m.name = 'محل عماد بحرية'
  and not exists (select 1 from public.products x where x.name = 'شنطة صيد بحرية' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'طاقية بحرية UV', 'gear', m.id, null, 0, null, null, true, false
from public.merchants m
where m.name = 'محل عماد بحرية'
  and not exists (select 1 from public.products x where x.name = 'طاقية بحرية UV' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'بوص تشويح ٥ م فيبر كاست ويت ١٠٠–١٥٠ جم', 'gear', m.id, 460, 0, 'قطعة', 'عرض بدل ٥٠٠ ج — سعر منشور من المحل', true, false
from public.merchants m
where m.name = 'مدمن صيد'
  and not exists (select 1 from public.products x where x.name = 'بوص تشويح ٥ م فيبر كاست ويت ١٠٠–١٥٠ جم' and x.merchant_id = m.id);
commit;

-- تحقق
select 'المحلات' as البند, count(*) from public.merchants
union all select 'المنتجات', count(*) from public.products;

-- ملاحظة: باقي المحلات المرشحة (٣٠) مش هنا. موجودة في store/candidates.json
-- ومش بتتعرض في المتجر لحد ما بياناتها تتأكد من المحل نفسه.
