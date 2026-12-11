-- 0013 單位名稱標準化（2026-12-11）
-- 考生自填的 unit_name 原樣保留；另外存標準化結果，後台統計改用標準欄位：
--   channel（外勤/內勤/專銷/多元通路）、dept（部室）、region（區部）、unit_std（通訊處）、
--   unit_match（unit/region/dept/internal/none/manual）
-- 新報名或改單位時由觸發器自動對應；後台手動指定的（manual）不會被覆蓋，除非 unit_name 本身被改。
-- 標準名單與 std_unit() 來自 exam-ops/units（build_units_sql.py 產生，下方原樣貼入）。

-- 標準單位對照表與自動對應函數（由 exam-ops/units/build_units_sql.py 產生，請勿手改）
-- 來源：【統計】202612_外幣測驗統計.xls／持證率_單位（現職更新至 20261125）
-- 可重複執行：每次會以最新名單覆蓋 units_ref
create table if not exists public.units_ref (
  ord         integer not null,
  dept        text not null,
  dept_code   text,
  region      text not null,
  region_code text,
  unit        text primary key
);
alter table public.units_ref enable row level security;
revoke all on public.units_ref from anon, public;
grant select on public.units_ref to authenticated;
drop policy if exists units_ref_read on public.units_ref;
create policy units_ref_read on public.units_ref for select to authenticated using (true);

delete from public.units_ref;
insert into public.units_ref (ord, dept, dept_code, region, region_code, unit) values
(1,'營業推展部','A0F000','士林區部','AD4000','士林通訊處'),
(2,'營業推展部','A0F000','士林區部','AD4000','天母通訊處'),
(3,'營業推展部','A0F000','士林區部','AD4000','文林通訊處'),
(4,'營業推展部','A0F000','士林區部','AD4000','北投通訊處'),
(5,'營業推展部','A0F000','士林區部','AD4000','石牌通訊處'),
(6,'營業推展部','A0F000','士林區部','AD4000','淡水通訊處'),
(7,'營業推展部','A0F000','士林區部','AD4000','淡江通訊處'),
(8,'營業推展部','A0F000','士林區部','AD4000','陽明通訊處'),
(9,'營業推展部','A0F000','士林區部','AD4000','圓山通訊處'),
(10,'營業推展部','A0F000','大文區部','APS000','木柵通訊處'),
(11,'營業推展部','A0F000','大文區部','APS000','永和通訊處'),
(12,'營業推展部','A0F000','大文區部','APS000','和興通訊處'),
(13,'營業推展部','A0F000','大文區部','APS000','景平通訊處'),
(14,'營業推展部','A0F000','大文區部','APS000','景安通訊處'),
(15,'營業推展部','A0F000','大文區部','APS000','景美通訊處'),
(16,'營業推展部','A0F000','大文區部','APS000','新店通訊處'),
(17,'營業推展部','A0F000','中山區部','A2B000','大新通訊處'),
(18,'營業推展部','A0F000','中山區部','A2B000','仰德通訊處'),
(19,'營業推展部','A0F000','中山區部','A2B000','仰賢通訊處'),
(20,'營業推展部','A0F000','中山區部','A2B000','宏業通訊處'),
(21,'營業推展部','A0F000','中山區部','A2B000','宏德通訊處'),
(22,'營業推展部','A0F000','中山區部','A2B000','信義通訊處'),
(23,'營業推展部','A0F000','中壢區部','ADS000','中壢通訊處'),
(24,'營業推展部','A0F000','中壢區部','ADS000','平鎮通訊處'),
(25,'營業推展部','A0F000','中壢區部','ADS000','楊梅通訊處'),
(26,'營業推展部','A0F000','中壢區部','ADS000','龍潭通訊處'),
(27,'營業推展部','A0F000','中壢區部','ADS000','壢富通訊處'),
(28,'營業推展部','A0F000','中壢區部','ADS000','觀音通訊處'),
(29,'營業推展部','A0F000','宜花區部','ADJ000','玉里通訊處'),
(30,'營業推展部','A0F000','宜花區部','ADJ000','宜成通訊處'),
(31,'營業推展部','A0F000','宜花區部','ADJ000','宜和通訊處'),
(32,'營業推展部','A0F000','宜花區部','ADJ000','宜泰通訊處'),
(33,'營業推展部','A0F000','宜花區部','ADJ000','宜興通訊處'),
(34,'營業推展部','A0F000','宜花區部','ADJ000','花市通訊處'),
(35,'營業推展部','A0F000','宜花區部','ADJ000','保吉通訊處'),
(36,'營業推展部','A0F000','宜花區部','ADJ000','礁溪通訊處'),
(37,'營業推展部','A0F000','宜花區部','ADJ000','羅東通訊處'),
(38,'營業推展部','A0F000','宜花區部','ADJ000','羅興通訊處'),
(39,'營業推展部','A0F000','松信區部','APQ000','大安通訊處'),
(40,'營業推展部','A0F000','松信區部','APQ000','台欣通訊處'),
(41,'營業推展部','A0F000','松信區部','APQ000','安和通訊處'),
(42,'營業推展部','A0F000','松信區部','APQ000','宏揚通訊處'),
(43,'營業推展部','A0F000','松信區部','APQ000','和平通訊處'),
(44,'營業推展部','A0F000','松信區部','APQ000','螢橋通訊處'),
(45,'營業推展部','A0F000','板橋區部','ADR000','三和通訊處'),
(46,'營業推展部','A0F000','板橋區部','ADR000','大漢通訊處'),
(47,'營業推展部','A0F000','板橋區部','ADR000','板盛通訊處'),
(48,'營業推展部','A0F000','板橋區部','ADR000','板富通訊處'),
(49,'營業推展部','A0F000','板橋區部','ADR000','板榮通訊處'),
(50,'營業推展部','A0F000','板橋區部','ADR000','重陽通訊處'),
(51,'營業推展部','A0F000','板橋區部','ADR000','新盛通訊處'),
(52,'營業推展部','A0F000','桃園區部','AD5000','八德通訊處'),
(53,'營業推展部','A0F000','桃園區部','AD5000','大園通訊處'),
(54,'營業推展部','A0F000','桃園區部','AD5000','桃一通訊處'),
(55,'營業推展部','A0F000','桃園區部','AD5000','桃揚通訊處'),
(56,'營業推展部','A0F000','桃園區部','AD5000','新桃通訊處'),
(57,'營業推展部','A0F000','桃園區部','AD5000','龜山通訊處'),
(58,'營業推展部','A0F000','桃園區部','AD5000','蘆竹通訊處'),
(59,'營業推展部','A0F000','基隆區部','ADA000','七堵通訊處'),
(60,'營業推展部','A0F000','基隆區部','ADA000','內湖通訊處'),
(61,'營業推展部','A0F000','基隆區部','ADA000','汐止通訊處'),
(62,'營業推展部','A0F000','基隆區部','ADA000','金山通訊處'),
(63,'營業推展部','A0F000','基隆區部','ADA000','信隆通訊處'),
(64,'營業推展部','A0F000','基隆區部','ADA000','南港通訊處'),
(65,'營業推展部','A0F000','基隆區部','ADA000','海昌通訊處'),
(66,'營業推展部','A0F000','新莊區部','ADZ000','五股通訊處'),
(67,'營業推展部','A0F000','新莊區部','ADZ000','重和通訊處'),
(68,'營業推展部','A0F000','新莊區部','ADZ000','泰山通訊處'),
(69,'營業推展部','A0F000','新莊區部','ADZ000','菜寮通訊處'),
(70,'營業推展部','A0F000','新莊區部','ADZ000','新泰通訊處'),
(71,'營業推展部','A0F000','新莊區部','ADZ000','新榮通訊處'),
(72,'營業推展部','A0F000','新莊區部','ADZ000','新興通訊處'),
(73,'營業推展部','A0F000','新莊區部','ADZ000','蘆洲通訊處'),
(74,'營業推展部','A0F000','樹林區部','A3J000','三峽通訊處'),
(75,'營業推展部','A0F000','樹林區部','A3J000','土城通訊處'),
(76,'營業推展部','A0F000','樹林區部','A3J000','樹昌通訊處'),
(77,'營業推展部','A0F000','樹林區部','A3J000','樹林通訊處'),
(78,'營業推展部','A0F000','樹林區部','A3J000','樹達通訊處'),
(79,'營業推展部','A0F000','樹林區部','A3J000','鶯歌通訊處'),
(80,'業務推展部','A0E000','南投區部','A2J000','名間通訊處'),
(81,'業務推展部','A0E000','南投區部','A2J000','竹山通訊處'),
(82,'業務推展部','A0E000','南投區部','A2J000','投欣通訊處'),
(83,'業務推展部','A0E000','南投區部','A2J000','南投通訊處'),
(84,'業務推展部','A0E000','南投區部','A2J000','埔里通訊處'),
(85,'業務推展部','A0E000','南投區部','A2J000','埔欣通訊處'),
(86,'業務推展部','A0E000','南投區部','A2J000','草屯通訊處'),
(87,'業務推展部','A0E000','南投區部','A2J000','草欣通訊處'),
(88,'業務推展部','A0E000','員林區部','A2N000','北斗通訊處'),
(89,'業務推展部','A0E000','員林區部','A2N000','田中通訊處'),
(90,'業務推展部','A0E000','員林區部','A2N000','西螺通訊處'),
(91,'業務推展部','A0E000','員林區部','A2N000','社頭通訊處'),
(92,'業務推展部','A0E000','員林區部','A2N000','虎尾通訊處'),
(93,'業務推展部','A0E000','員林區部','A2N000','員成通訊處'),
(94,'業務推展部','A0E000','員林區部','A2N000','員昌通訊處'),
(95,'業務推展部','A0E000','員林區部','A2N000','員林通訊處'),
(96,'業務推展部','A0E000','復興區部','A2D000','中欣通訊處'),
(97,'業務推展部','A0E000','復興區部','A2D000','中泰通訊處'),
(98,'業務推展部','A0E000','復興區部','A2D000','中嘉通訊處'),
(99,'業務推展部','A0E000','復興區部','A2D000','中榮通訊處'),
(100,'業務推展部','A0E000','復興區部','A2D000','五權通訊處'),
(101,'業務推展部','A0E000','復興區部','A2D000','太平通訊處'),
(102,'業務推展部','A0E000','復興區部','A2D000','文昌通訊處'),
(103,'業務推展部','A0E000','復興區部','A2D000','烏日通訊處'),
(104,'業務推展部','A0E000','復興區部','A2D000','霧峰通訊處'),
(105,'業務推展部','A0E000','惠國區部','ADH000','中昌通訊處'),
(106,'業務推展部','A0E000','惠國區部','ADH000','中南通訊處'),
(107,'業務推展部','A0E000','惠國區部','ADH000','中盛通訊處'),
(108,'業務推展部','A0E000','惠國區部','ADH000','民權通訊處'),
(109,'業務推展部','A0E000','惠國區部','ADH000','永昌通訊處'),
(110,'業務推展部','A0E000','惠國區部','ADH000','沙鹿通訊處'),
(111,'業務推展部','A0E000','惠國區部','ADH000','清水通訊處'),
(112,'業務推展部','A0E000','惠國區部','ADH000','清新通訊處'),
(113,'業務推展部','A0E000','新苗區部','A2C000','文苑通訊處'),
(114,'業務推展部','A0E000','新苗區部','A2C000','竹一通訊處'),
(115,'業務推展部','A0E000','新苗區部','A2C000','竹北通訊處'),
(116,'業務推展部','A0E000','新苗區部','A2C000','竹東通訊處'),
(117,'業務推展部','A0E000','新苗區部','A2C000','苗盛通訊處'),
(118,'業務推展部','A0E000','新苗區部','A2C000','苗富通訊處'),
(119,'業務推展部','A0E000','新苗區部','A2C000','新昌通訊處'),
(120,'業務推展部','A0E000','新苗區部','A2C000','新福通訊處'),
(121,'業務推展部','A0E000','新苗區部','A2C000','新豐通訊處'),
(122,'業務推展部','A0E000','新苗區部','A2C000','頭份通訊處'),
(123,'業務推展部','A0E000','彰化區部','ADC000','二林通訊處'),
(124,'業務推展部','A0E000','彰化區部','ADC000','秀水通訊處'),
(125,'業務推展部','A0E000','彰化區部','ADC000','和美通訊處'),
(126,'業務推展部','A0E000','彰化區部','ADC000','鹿港通訊處'),
(127,'業務推展部','A0E000','彰化區部','ADC000','鹿興通訊處'),
(128,'業務推展部','A0E000','彰化區部','ADC000','溪湖通訊處'),
(129,'業務推展部','A0E000','彰化區部','ADC000','彰市通訊處'),
(130,'業務推展部','A0E000','彰化區部','ADC000','彰昌通訊處'),
(131,'業務推展部','A0E000','豐原區部','ADD000','大甲通訊處'),
(132,'業務推展部','A0E000','豐原區部','ADD000','大雅通訊處'),
(133,'業務推展部','A0E000','豐原區部','ADD000','甲昌通訊處'),
(134,'業務推展部','A0E000','豐原區部','ADD000','東勢通訊處'),
(135,'業務推展部','A0E000','豐原區部','ADD000','潭子通訊處'),
(136,'業務推展部','A0E000','豐原區部','ADD000','豐東通訊處'),
(137,'業務推展部','A0E000','豐原區部','ADD000','豐原通訊處'),
(138,'業務推展部','A0E000','豐原區部','ADD000','豐榮通訊處'),
(139,'業務開發部','A0M000','台東區部','ADU000','東市通訊處'),
(140,'業務開發部','A0M000','台東區部','ADU000','東昌通訊處'),
(141,'業務開發部','A0M000','台東區部','ADU000','東勝通訊處'),
(142,'業務開發部','A0M000','台東區部','ADU000','東鑫通訊處'),
(143,'業務開發部','A0M000','南市區部','A2M000','大誠通訊處'),
(144,'業務開發部','A0M000','南市區部','A2M000','文和通訊處'),
(145,'業務開發部','A0M000','南市區部','A2M000','文賢通訊處'),
(146,'業務開發部','A0M000','南市區部','A2M000','永康通訊處'),
(147,'業務開發部','A0M000','南市區部','A2M000','永勝通訊處'),
(148,'業務開發部','A0M000','南市區部','A2M000','立人通訊處'),
(149,'業務開發部','A0M000','南市區部','A2M000','安順通訊處'),
(150,'業務開發部','A0M000','南市區部','A2M000','崇明通訊處'),
(151,'業務開發部','A0M000','南市區部','A2M000','崇德通訊處'),
(152,'業務開發部','A0M000','南都區部','ADM000','佳里通訊處'),
(153,'業務開發部','A0M000','南都區部','ADM000','官田通訊處'),
(154,'業務開發部','A0M000','南都區部','ADM000','麻豆通訊處'),
(155,'業務開發部','A0M000','南都區部','ADM000','新化通訊處'),
(156,'業務開發部','A0M000','南都區部','ADM000','新益通訊處'),
(157,'業務開發部','A0M000','南都區部','ADM000','新營通訊處'),
(158,'業務開發部','A0M000','南都區部','ADM000','學甲通訊處'),
(159,'業務開發部','A0M000','南都區部','ADM000','關廟通訊處'),
(160,'業務開發部','A0M000','屏東區部','A2X000','里港通訊處'),
(161,'業務開發部','A0M000','屏東區部','A2X000','東港通訊處'),
(162,'業務開發部','A0M000','屏東區部','A2X000','屏欣通訊處'),
(163,'業務開發部','A0M000','屏東區部','A2X000','屏揚通訊處'),
(164,'業務開發部','A0M000','屏東區部','A2X000','屏榮通訊處'),
(165,'業務開發部','A0M000','屏東區部','A2X000','恆春通訊處'),
(166,'業務開發部','A0M000','屏東區部','A2X000','潮州通訊處'),
(167,'業務開發部','A0M000','高市區部','ADN000','九如通訊處'),
(168,'業務開發部','A0M000','高市區部','ADN000','三民通訊處'),
(169,'業務開發部','A0M000','高市區部','ADN000','永達通訊處'),
(170,'業務開發部','A0M000','高市區部','ADN000','前金通訊處'),
(171,'業務開發部','A0M000','高市區部','ADN000','苓雅通訊處'),
(172,'業務開發部','A0M000','高市區部','ADN000','高三通訊處'),
(173,'業務開發部','A0M000','高市區部','ADN000','凱旋通訊處'),
(174,'業務開發部','A0M000','高市區部','ADN000','新雅通訊處'),
(175,'業務開發部','A0M000','高市區部','ADN000','鼓山通訊處'),
(176,'業務開發部','A0M000','高都區部','AD6000','仁武通訊處'),
(177,'業務開發部','A0M000','高都區部','AD6000','岡山通訊處'),
(178,'業務開發部','A0M000','高都區部','AD6000','阿蓮通訊處'),
(179,'業務開發部','A0M000','高都區部','AD6000','馬公通訊處'),
(180,'業務開發部','A0M000','高都區部','AD6000','梓官通訊處'),
(181,'業務開發部','A0M000','高都區部','AD6000','楠梓通訊處'),
(182,'業務開發部','A0M000','高都區部','AD6000','路竹通訊處'),
(183,'業務開發部','A0M000','高都區部','AD6000','旗山通訊處'),
(184,'業務開發部','A0M000','雲嘉區部','ADW000','斗六通訊處'),
(185,'業務開發部','A0M000','雲嘉區部','ADW000','斗南通訊處'),
(186,'業務開發部','A0M000','雲嘉區部','ADW000','北港通訊處'),
(187,'業務開發部','A0M000','雲嘉區部','ADW000','民雄通訊處'),
(188,'業務開發部','A0M000','雲嘉區部','ADW000','白河通訊處'),
(189,'業務開發部','A0M000','雲嘉區部','ADW000','崙背通訊處'),
(190,'業務開發部','A0M000','雲嘉區部','ADW000','嘉明通訊處'),
(191,'業務開發部','A0M000','雲嘉區部','ADW000','嘉興通訊處'),
(192,'業務開發部','A0M000','鳳山區部','ADF000','大發通訊處'),
(193,'業務開發部','A0M000','鳳山區部','ADF000','五甲通訊處'),
(194,'業務開發部','A0M000','鳳山區部','ADF000','林園通訊處'),
(195,'業務開發部','A0M000','鳳山區部','ADF000','金門通訊處'),
(196,'業務開發部','A0M000','鳳山區部','ADF000','鳥松通訊處'),
(197,'業務開發部','A0M000','鳳山區部','ADF000','福港通訊處'),
(198,'業務開發部','A0M000','鳳山區部','ADF000','鳳南通訊處'),
(199,'業務開發部','A0M000','鳳山區部','ADF000','鳳興通訊處');

-- 自填單位文字 → (level, dept, region, unit)
--   level: unit（對到通訊處）/ region（只對到區部）/ dept（只對到部室）/ internal（像內勤）/ none
create or replace function public.std_unit(p_text text,
  out level text, out dept text, out region text, out unit text)
language plpgsql stable set search_path = public as $$
#variable_conflict use_column
declare
  s text := replace(regexp_replace(coalesce(p_text, ''), '[[:space:]\-－/／、,，．.]', '', 'g'), '新光', '');
  s_unit text;
  rh record;
  rx text;
  u record;
begin
  level := 'none';
  if s = '' then return; end if;
  -- 「XX區」字樣 → 區部
  select r.dept, r.region, replace(r.region, '區部', '') core into rh
    from (select distinct dept, region, min(ord) o from units_ref group by 1, 2) r
   where strpos(s, replace(r.region, '區部', '') || '區') > 0
   order by length(replace(r.region, '區部', '')) desc, r.o limit 1;
  s_unit := s;
  if found then
    select '(' || string_agg(distinct replace(region, '區部', ''), '|') || ')區部?' into rx from units_ref;
    s_unit := regexp_replace(s, rx, '', 'g');
  end if;
  -- 找單位：同時出現多個時取最右邊（先寫區部再寫單位的習慣），同位置取較長者
  select x.dept, x.region, x.unit into u from (
    select ur.*, replace(ur.unit, '通訊處', '') core,
           length(s_unit) - strpos(reverse(s_unit), reverse(replace(ur.unit, '通訊處', ''))) - length(replace(ur.unit, '通訊處', '')) + 2 lastpos
      from units_ref ur
     where strpos(s_unit, replace(ur.unit, '通訊處', '')) > 0) x
   order by (rh.region is not null and x.region = rh.region) desc, x.lastpos desc, length(x.core) desc, x.ord
   limit 1;
  if found then
    level := 'unit'; dept := u.dept; region := u.region; unit := u.unit; return;
  end if;
  if rh.region is null then
    select r.dept, r.region, replace(r.region, '區部', '') core into rh
      from (select distinct dept, region, min(ord) o from units_ref group by 1, 2) r
     where left(s, length(replace(r.region, '區部', ''))) = replace(r.region, '區部', '')
       and length(s) <= length(replace(r.region, '區部', '')) + 2
     order by length(replace(r.region, '區部', '')) desc, r.o limit 1;
  end if;
  if rh.region is not null then
    level := 'region'; dept := rh.dept; region := rh.region; return;
  end if;
  select d.dept into std_unit.dept from (select distinct ur.dept from units_ref ur) d
   where strpos(s, replace(d.dept, '部', '')) > 0 limit 1;
  if std_unit.dept is not null then level := 'dept'; return; end if;
  if exists (select 1 from unnest(array['訓練','總公司','內勤','人資','行政','專銷','多元','銀保','經代']) h where strpos(s, h) > 0) then level := 'internal'; end if;
end;
$$;
grant execute on function public.std_unit(text) to authenticated;

alter table public.students
  add column if not exists channel    text,
  add column if not exists dept       text,
  add column if not exists unit_std   text,
  add column if not exists unit_match text;
alter table public.students drop constraint if exists students_channel_chk;
alter table public.students add constraint students_channel_chk
  check (channel is null or channel in ('外勤', '內勤', '專銷', '多元通路'));

create or replace function public.students_std_unit()
returns trigger language plpgsql security definer set search_path = public as $$
declare r record;
begin
  if tg_op = 'UPDATE' and new.unit_name is not distinct from old.unit_name then
    return new;
  end if;
  if tg_op = 'INSERT' and new.unit_match = 'manual' then
    return new;
  end if;
  select * into r from public.std_unit(new.unit_name);
  new.unit_match := r.level;
  new.dept := r.dept; new.region := r.region; new.unit_std := r.unit;
  new.channel := case when r.level in ('unit', 'region', 'dept') then '外勤'
                      when r.level = 'internal' then coalesce(nullif(new.channel, '外勤'), '內勤')
                      else new.channel end;
  return new;
end;
$$;
revoke all on function public.students_std_unit() from public, anon, authenticated;
drop trigger if exists students_std_unit on public.students;
create trigger students_std_unit before insert or update of unit_name on public.students
  for each row execute function public.students_std_unit();

-- 回填既有學員（不動 unit_name；已手動指定的跳過）
update public.students s
   set unit_match = r.level, dept = r.dept, region = r.region, unit_std = r.unit,
       channel = case when r.level in ('unit', 'region', 'dept') then '外勤'
                      when r.level = 'internal' then '內勤' else s.channel end
  from public.students s2, lateral public.std_unit(s2.unit_name) r
 where s.id = s2.id and coalesce(s.unit_match, '') <> 'manual';

/* 回滾：
drop trigger if exists students_std_unit on public.students;
drop function if exists public.students_std_unit(), public.std_unit(text);
alter table public.students drop constraint if exists students_channel_chk,
  drop column if exists channel, drop column if exists dept, drop column if exists unit_std, drop column if exists unit_match;
update public.students set region = null;   -- region 原本全部是空的
drop table if exists public.units_ref;
*/
