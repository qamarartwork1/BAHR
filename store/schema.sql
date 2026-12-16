-- ============================================================
-- بحر — نظام المتجر (schema + بيانات)
-- ٣٣ محل + ٨ منتجات. شغّله مرة واحدة في Supabase → SQL Editor.
-- كل سطر محمي بـ«لو موجود متكررش» فينفع يتشغّل أكتر من مرة.
-- ============================================================

-- ١) الأعمدة اللي المتجر محتاجها زيادة على الجداول الموجودة
alter table public.merchants add column if not exists area       text;   -- المنطقة (للفلتر)
alter table public.merchants add column if not exists whatsapp   text;   -- رقم واتساب لو مختلف عن phone
alter table public.merchants add column if not exists hours      text;   -- مواعيد العمل كنص
alter table public.merchants add column if not exists page_url   text;   -- صفحة المحل/موقعه
alter table public.products  add column if not exists price_note text;   -- «يتحدد من المحل» وأمثالها
alter table public.products  add column if not exists updated_at timestamptz default now();

-- ٢) فيو للقراءة العامة: صف واحد لكل منتج + بيانات محله
create or replace view public.store_products as
select p.id, p.name, p.category, p.price_egp, p.price_note, p.unit, p.description,
       p.image_path, p.stock, p.active,
       m.id as merchant_id, m.name as merchant_name, m.area, m.phone, m.whatsapp,
       m.hours, m.address
from public.products p
join public.merchants m on m.id = p.merchant_id
where p.active;
grant select on public.store_products to anon, authenticated;

-- ٣) المحلات
begin;
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'محمد السيد لأدوات الصيد', '034814773', '13 ش أبو وردة، بحري', 'approved', 'الأنفوشي / بحري', null, null
where not exists (select 1 from public.merchants m where m.name = 'محمد السيد لأدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'FISHER HOUSE', '01207552214', 'بحري، أمام سيدي العدوي عالترام، بجوار القباني الكاوتش', 'approved', 'الأنفوشي / بحري', '01207552214', null
where not exists (select 1 from public.merchants m where m.name = 'FISHER HOUSE');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'سعيد وأولاده لأدوات الصيد', '01008024345', 'ش ابن حاتم، الجمرك، أمام قصر ثقافة الأنفوشي', 'approved', 'الأنفوشي / الجمرك', '01008024345', null
where not exists (select 1 from public.merchants m where m.name = 'سعيد وأولاده لأدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'كونه لمعدات الغطس', '01064532132', '50 ش سيدي نصر الدين، السيالة شرق، الجمرك', 'approved', 'الأنفوشي / السيالة', '01064532132', null
where not exists (select 1 from public.merchants m where m.name = 'كونه لمعدات الغطس');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'السبخى لأدوات الصيد والمستلزمات', '01555955440', '14 ش مصطفى محمد إسماعيل، الأزاريتة', 'approved', 'الشاطبي / الأزاريتة', '01555955440', null
where not exists (select 1 from public.merchants m where m.name = 'السبخى لأدوات الصيد والمستلزمات');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'الشركة المصرية للصيد ومعداته', '034947102', '53 طريق الحرية، محطة الرمل', 'approved', 'محطة الرمل', null, null
where not exists (select 1 from public.merchants m where m.name = 'الشركة المصرية للصيد ومعداته');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'Pirates Fishing Tackle — الفهيم', '01222945121', '10 ش مختار عبد الحليم خلاف، سابا باشا — أرضي: 035835748', 'approved', 'أول الرمل / سابا باشا', '01222945121', null
where not exists (select 1 from public.merchants m where m.name = 'Pirates Fishing Tackle — الفهيم');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'فهد البحار للوازم الصيد والطعوم', '01004090920', '18 ش نجيب البستاني من ش الجلاء — أرضي: 035782878', 'approved', 'تاني الرمل', '01004090920', null
where not exists (select 1 from public.merchants m where m.name = 'فهد البحار للوازم الصيد والطعوم');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'Alex Pro Fishing', '034203373', 'ش الدكتور يحيى المشد، عزبة سعد', 'approved', 'سبورتنج / سيدي جابر', null, null
where not exists (select 1 from public.merchants m where m.name = 'Alex Pro Fishing');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'محلات عمر الصياد (فرع سموحة)', '01066697005', '18 ش بن رشيد، خلف مكتب الصحة، عزبة سعد، سموحة', 'approved', 'سبورتنج / سيدي جابر', '01066697005', null
where not exists (select 1 from public.merchants m where m.name = 'محلات عمر الصياد (فرع سموحة)');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'سبيط لأدوات الصيد', '01220014346', 'ش 15 متفرع من جمال عبد الناصر، سيدي بشر بحري', 'approved', 'سيدي بشر', '01220014346', null
where not exists (select 1 from public.merchants m where m.name = 'سبيط لأدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'أباتشي لأدوات الصيد (APACHY)', '01221776609', '2 ش أحمد محسن متفرع من ش أديب، السيوف شماعة', 'approved', 'السيوف شماعة / المنتزه', '01221776609', null
where not exists (select 1 from public.merchants m where m.name = 'أباتشي لأدوات الصيد (APACHY)');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'محل عمر الصياد', '01225733321', '14 السيوف، خاتم المرسلين', 'approved', 'السيوف / ثان المنتزة', '01225733321', null
where not exists (select 1 from public.merchants m where m.name = 'محل عمر الصياد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'الدغيدي لأدوات الصيد والطعوم', '01227453036', '17 السباعي، سيدي بشر بحري، أول المنتزه — أرضي: 035556884', 'approved', 'أول المنتزه / السباعي', '01227453036', null
where not exists (select 1 from public.merchants m where m.name = 'الدغيدي لأدوات الصيد والطعوم');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'الحسين لأدوات صيد الأسماك', '01227616132', 'ش عبد الحليم محمود (وهران سابقًا) متفرع من جمال عبد الناصر — أرضي: 035400689', 'approved', 'العصافرة / المندرة البحرية', '01227616132', null
where not exists (select 1 from public.merchants m where m.name = 'الحسين لأدوات صيد الأسماك');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'Lord for fishing tools — اللورد', '01095198432', '2 ش أحمد تيسير، بجوار كافيتريا أبو العرب، متفرع من الملك حفني', 'approved', 'العصافرة', '01095198432', null
where not exists (select 1 from public.merchants m where m.name = 'Lord for fishing tools — اللورد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'البشاوى لأدوات الصيد', '01283607005', 'ش الشهيد مصطفى البشاوى متفرع من ش الشهيد علي المصري، ميامي', 'approved', 'ميامي', '01283607005', null
where not exists (select 1 from public.merchants m where m.name = 'البشاوى لأدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'مدمن صيد', '01278829101', 'البوابة 8، ش فضة', 'approved', 'العجمي', '01278829101', null
where not exists (select 1 from public.merchants m where m.name = 'مدمن صيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'الصياد السكندرى لتجارة أدوات الصيد', '01284907706', 'ش مشتل عبير الزهور، أمام كافتيريا الطماوي', 'approved', 'العجمي', '01284907706', null
where not exists (select 1 from public.merchants m where m.name = 'الصياد السكندرى لتجارة أدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'الصياد محمود عثمان لأدوات الصيد والطعوم', '01282346955', 'أمام حلواني كلاسيك، بجوار مستشفى الهانوفيل التخصصي', 'approved', 'الهانوفيل', '01282346955', null
where not exists (select 1 from public.merchants m where m.name = 'الصياد محمود عثمان لأدوات الصيد والطعوم');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'براكودا لأستيراد أدوات الصيد', '01276931595', 'طريق الإسكندرية–مطروح، بجوار حلواني كلاسيك', 'approved', 'الهانوفيل', '01276931595', null
where not exists (select 1 from public.merchants m where m.name = 'براكودا لأستيراد أدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'المروة لأدوات الصيد', '01003447209', 'كم 19.5 طريق إسكندرية مطروح، أبو يوسف', 'approved', 'البيطاش / أبو يوسف', '01003447209', null
where not exists (select 1 from public.merchants m where m.name = 'المروة لأدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'تامر لأدوات الصيد والطعوم الحية', '01229877550', 'بعد البوسطة الجديدة، بجوار مخزن الأنابيب على البحر', 'approved', 'الدخيلة', '01229877550', null
where not exists (select 1 from public.merchants m where m.name = 'تامر لأدوات الصيد والطعوم الحية');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'الصياد (الدخيلة)', '01208860666', 'ش مسجد علام، متفرع من الطريق', 'approved', 'الدخيلة', '01208860666', null
where not exists (select 1 from public.merchants m where m.name = 'الصياد (الدخيلة)');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'الصياد حودة راغب للطعوم وأدوات الصيد', '01211800830', 'جنب مدرسة الدخيلة الابتدائية المشتركة، الدخيلة', 'approved', 'الدخيلة', '01211800830', null
where not exists (select 1 from public.merchants m where m.name = 'الصياد حودة راغب للطعوم وأدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'مكاوي لأدوات الصيد', '01018420409', 'القباري، بجوار سلطنة القباري — فرع ٢: محمد نجيب، 4 ش علي باشا إبراهيم', 'approved', 'القباري (خارج الشريط)', '01018420409', null
where not exists (select 1 from public.merchants m where m.name = 'مكاوي لأدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'حودة الدودح / شبكة وسنارة', '01277968867', '18 ش ابن ملاعب، بجوار مسجد النصر، أمام شركة كابو', 'approved', 'الحضرة القبلية (خارج الشريط)', '01277968867', null
where not exists (select 1 from public.merchants m where m.name = 'حودة الدودح / شبكة وسنارة');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'Happy Fishing لأدوات الصيد', '01000773738', '10 ش جعفر متفرع من زين العابدين والرصافة، بجوار مسجد الروضة', 'approved', 'محرم بك (خارج الشريط)', '01000773738', null
where not exists (select 1 from public.merchants m where m.name = 'Happy Fishing لأدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'Fish Finder — فيش فيندر', '01060001494', 'أمام مسجد الخليل، ش سيدهم متفرع من ش جرين، خلف المستشفى القبطي', 'approved', 'محرم بك (خارج الشريط)', '01060001494', null
where not exists (select 1 from public.merchants m where m.name = 'Fish Finder — فيش فيندر');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'الرشيدى لأدوات صيد الأسماك', '01221362265', 'ش الشهيدة أم صابر', 'approved', 'محرم بك (خارج الشريط)', '01221362265', null
where not exists (select 1 from public.merchants m where m.name = 'الرشيدى لأدوات صيد الأسماك');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'سمكة لأدوات الصيد', '01212141116', '8 ش الكوتاهية، خلف دوران سانتا', 'approved', 'الإبراهيمية (خارج الشريط)', '01212141116', null
where not exists (select 1 from public.merchants m where m.name = 'سمكة لأدوات الصيد');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'محمد الحوت — أدوات صيد وطعوم وأسماك', '01559531000', '30 ش طه حمادي، كليوباترا', 'approved', 'كليوباترا', '01559531000', '١٠ص – ١٠م'
where not exists (select 1 from public.merchants m where m.name = 'محمد الحوت — أدوات صيد وطعوم وأسماك');
insert into public.merchants (name, phone, address, status, area, whatsapp, hours)
select 'محل عماد بحرية', '01225721432', 'ش الطبيبي — بجوار معهد عبد الغفار — الأستناوي، الورديان', 'approved', 'الورديان / مينا البصل', '01225721432', null
where not exists (select 1 from public.merchants m where m.name = 'محل عماد بحرية');
commit;

-- ٤) المنتجات والأسعار (المخزون 0 = مش قابل للطلب من التطبيق لحد ما المحل يوافق)
begin;
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'عود جيجنج هاريكان ١.٨ م قطعتين كربون', 'gear', m.id, 595, 0, 'قطعة', 'وزن جيج ١٠٠–٣٠٠ — سعر منشور من المحل', true, false
from public.merchants m
where m.name = 'Pirates Fishing Tackle — الفهيم'
  and not exists (select 1 from public.products x where x.name = 'عود جيجنج هاريكان ١.٨ م قطعتين كربون' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'ستيك بيت للبوبينج ١٨ سم', 'bait', m.id, 250, 0, 'قطعة', 'ألوان مختلفة — سعر منشور من المحل', true, false
from public.merchants m
where m.name = 'Pirates Fishing Tackle — الفهيم'
  and not exists (select 1 from public.products x where x.name = 'ستيك بيت للبوبينج ١٨ سم' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'بوص تشويح ٥ م فيبر كاست ويت ١٠٠–١٥٠ جم', 'gear', m.id, 460, 0, 'قطعة', 'عرض بدل ٥٠٠ ج — سعر منشور من المحل', true, false
from public.merchants m
where m.name = 'مدمن صيد'
  and not exists (select 1 from public.products x where x.name = 'بوص تشويح ٥ م فيبر كاست ويت ١٠٠–١٥٠ جم' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'جهاز أكسجين ٢ مخرج بشاشة و٥ سرعات', 'gear', m.id, 225, 0, 'قطعة', 'سعر منشور من المحل ٠٨/٠٢/٢٠٢٥', true, false
from public.merchants m
where m.name = 'تامر لأدوات الصيد والطعوم الحية'
  and not exists (select 1 from public.products x where x.name = 'جهاز أكسجين ٢ مخرج بشاشة و٥ سرعات' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'بوصة صيد ٥.٤٠ م وزن ٢٤٠ جم', 'gear', m.id, 600, 0, 'قطعة', 'سعر منشور من المحل ١١/١١/٢٠٢٦', true, false
from public.merchants m
where m.name = 'مكاوي لأدوات الصيد'
  and not exists (select 1 from public.products x where x.name = 'بوصة صيد ٥.٤٠ م وزن ٢٤٠ جم' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'جرس إنذار للعض (بايت ألارم)', 'gear', m.id, 100, 0, 'قطعة', 'سعر منشور من المحل ٣١/١٠/٢٠٢٦', true, false
from public.merchants m
where m.name = 'مكاوي لأدوات الصيد'
  and not exists (select 1 from public.products x where x.name = 'جرس إنذار للعض (بايت ألارم)' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'سنار كرون رجل دبانه ذهبي', 'gear', m.id, 25, 0, 'باكو', 'سعر منشور من المحل ٠٤/٠٧/٢٠٢٦', true, false
from public.merchants m
where m.name = 'Happy Fishing لأدوات الصيد'
  and not exists (select 1 from public.products x where x.name = 'سنار كرون رجل دبانه ذهبي' and x.merchant_id = m.id);
insert into public.products (name, category, merchant_id, price_egp, stock, unit, description, active, sponsored)
select 'سنون صيد Orca', 'gear', m.id, 30, 0, 'باكو', 'سعر من بوستر المحل', true, false
from public.merchants m
where m.name = 'محل عماد بحرية'
  and not exists (select 1 from public.products x where x.name = 'سنون صيد Orca' and x.merchant_id = m.id);
commit;

-- ٥) تحقق
select 'المحلات' as البند, count(*) from public.merchants
union all select 'المنتجات', count(*) from public.products
union all select 'المنتجات المعروضة', count(*) from public.store_products;

-- ملاحظة أمان: القراءة العامة (anon) على merchants وproducts موجودة أصلاً في المشروع.
-- الكتابة محتاجة دور admin — المتجر بيقرأ بس، وده المقصود.
