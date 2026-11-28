---
jurisdiction: kr
data_files: [plates/kr.yml, plates/_decode/kr-authority-marks.yml, plates/_decode/kr-use-syllables.yml]
gate: L3
researcher: first-wave plates research (2026-08-02)
verifier: kr verification pass (2026-11-26/28), independent of the first wave
verified_at: 2026-11-28
base: 0e1ff7d
---

# South Korea (kr) plates — PRD-PLATES §5.3 verification dossier

- Dates: 2026-11-26 (started; stopped by a usage limit) and 2026-11-28 (completed). Agent: kr-verify (Opus), with Sonnet sub-agents for fetching and for transcribing drawings; every number used in the data was either read by the verifier or spot-checked against the page.
- Status: COMPLETE for the 21 original series and both decode tables; 6 series added; open questions at the end.
- Working folder (raw bytes, text extractions, sub-agent transcriptions): `~/vehiclesdb-plates-inbox/kr-2026-11-26/` (`VERIFICATION.md`, `sources/INDEX.md`).

## 0. What changed the picture

1. **The first wave's access route is dead.** It read law.go.kr through `DRF/lawService.do?OC=test`; that key is now refused ("사용자 정보 검증에 실패하였습니다"). Every citation in the three files now points at a public page that resolves to the cited version (`LSW/admRulInfoP.do?admRulSeq=…`, `/법령/…`, `LSW/lsInfoP.do?lsiSeq=…`).
2. **The pre-2009 history was findable.** The first wave wrote that the notice's history "begins at 2009-812" and called the 2006 long-plate date folklore. The 2009 version carries the 2008 text as an attachment, and the electronic official gazette (관보) holds 건설교통부고시 제2004-363호, **제2005-334호** and 제2006-431호. 제2005-334호's 부칙 starts the 520 x 110 mm plate on **2006-11-01** — now primary. The Enforcement Rule is on law.go.kr in all 86 versions from 1962, which dates the pre-notice formats and shows that the Rule *followed* the January 2004 region-less plate rather than starting it.
3. **The annex files the first wave cited are stubs.** Since 2012, the Annex 1 and 3-16 files on each version page are one-line notices ("… Zip 파일로 관리되므로 …"). The drawings are in each version's attachment `…(별표).zip`. All 132 sheets of the 2025-676 zip and the 2023-954 zip were obtained; the first wave's dimensions were right, its citations were not.
4. **Two things the first wave could not see:** the 11-days-or-more temporary plates went from **four digits to five** on 2025-12-16 (제2025-121호, stated in its own reason statement), and the use syllables **배, 하, 호 date from 2013-03-01** (제2013-30호), not "by 2019".

## 1. Instruments read

| Instrument | Read | Via |
|---|---|---|
| 「자동차 등록번호판 등의 기준에 관한 고시」 국토교통부고시 제2025-676호 (in force 2026-11-28) | **in full**: articles, 부칙, Art. 3/4/5/6 table images, Annexes 2, 2-1, 2-2, 15-2, 18 (PDF) and Annexes 1, 3-16 (zip, 132 sheets) | law.go.kr version page + attachment zip (flSeq 159059441) |
| The same notice, all 21 law.go.kr versions (2009-812 … 2025-676) | 부칙 in full; Art. 5(1) table images and motorcycle rule in every version; Art. 6 list in 2009, 2010, 2012-267, 2025-676 | law.go.kr |
| 제2023-954호 annex zip; 제2025-121호 reason statement (조문별 제·개정이유서) | zip: Annexes 9, 10, 17, 18 sheets; reasons in full | law.go.kr attachments |
| 국토해양부고시 제2008-243호 | **in full** (text attached to the 2009 version; annexes not included) | law.go.kr attachment flSeq 1790135 |
| 제2010-300호, 제2012-267호, 제2013-30호 amendment texts with 신·구조문대비표 | in full | law.go.kr attachments |
| 건설교통부고시 제2005-334호 (관보 제16116호), 제2004-363호 (관보 제15862호) | **in full** (text layer); annexes "건설교통부 홈페이지" (not printed) | electronic official gazette (gwanbo.go.kr) |
| 건설교통부고시 제2006-431호 (관보 제16358호) | in full, as a scan (sub-agent read; content consistent with 2008-243) | gazette |
| 자동차관리법 (current; versions in force 2025-02-17 and 2025-02-21) | 제3, 10, 27, 48-49, 52조; 부칙 of 법률 제20339호 | law.go.kr |
| 자동차관리법 시행규칙 (current) and 86 versions 1962-2009 (도로운송차량법시행규칙 to 1986) | plate articles in every version (sub-agent); 제6조 in 2003-01-02, 2003-11-22, 2004-11-29, 2004-12-06 and the current text read by the verifier | law.go.kr |
| 자동차등록령 제21조; 자동차관리법 시행령 제7조 | in part | law.go.kr |
| 건설기계관리법 제8조 and 시행규칙 제13조, 별표 1, 2 (current) and the Rule's history 1976-2026 | current 별표 2 in full (verifier); history via sub-agent, 1976 별표 3 re-read by the verifier | law.go.kr |
| 국토교통부고시 제2016-129호 「주한 외교용등 자동차의 관리에 관한 요령」; 외교부예규 제73호 | in part (number designation articles) | law.go.kr |
| 강원/전북 special-province acts | version lists (enactment and in-force dates) | law.go.kr |
| 국방부훈령 제3079호 「군용차량 운용 및 관리 훈령」 | in full (sub-agent); no plate format | law.go.kr |
| SOFA Article and Agreed Minutes | **not read** (usfk.mil 403, archive 429) | — |
| The 2003 notice that removed the region from private plates | **not found** | gazette title searches |
| MOLIT press releases (정책브리핑, KOGL Type 1) 2015-2026; MOLIT briefing 2014-07-03 | in full | korea.kr |

## 2. Findings (applied in the PR)

| # | Where | The file said | The source says | Changed to |
|---|---|---|---|---|
| F-1 | `instrument` | in force 제2025-121호; 2025-676 "in force 2026-11-27" | version list "[시행 2026. 11. 28.] [국토교통부고시 제2025-676호, 2025. 11. 27.]"; 부칙 "발령 후 1년이 경과한 날부터 시행" | instrument = 2025-676, in force 2026-11-28; full 21-version history recorded |
| F-2 | all citations | `DRF/lawService.do?OC=test…` | API refuses the key | reachable `admRulInfoP.do` / `/법령/` / `lsInfoP.do` URLs |
| F-3 | header, `instrument` | pre-2009 notices "NOT published — the single largest sourcing gap" | 2009-812 amends 2008-243 (text attached); gazette holds 2004-363, 2005-334, 2006-431 | predecessor chain and gazette sources recorded |
| F-4 | kr-noncommercial-7-long, -7-long-heavy, kr-commercial-long | start 2009 (upper bound); 2006-11-01 "folklore" | 제2005-334호 부칙 "①(시행일) 이 고시는 2006년11월 1일부터 시행한다. ②(번호판의 규격에 따른 적용례) … 520㎜×110㎜ 규격의 번호판을 부착하여야 하며 …" | start 2006, `enabling-instrument` |
| F-5 | kr-noncommercial-short / -large / kr-regional-noncommercial | 2004 primary from the Rule's "[전문개정 2004.12.6]" | Rule 제6조 in 2003-01-02, 2003-11-22, 2004-11-29: "등록번호판(외교용의 경우를 제외한다)에는 관할구역의 명칭을 기호로 표시할 것"; only 제415호 (2004-12-06) changes it. MOLIT 2014-07-03: "2004년 1월에 자동차 전국번호판이 도입" | 2004 kept, evidence `agency-stated-date`; notes explain the Rule followed the notice |
| F-6 | heavy 8-character series | enacted by 제2021-1084호 | enacted by **제2021-202호** (2021-02-17; 부칙 "2021년 11월 1일부터 시행"); 2021-1084 restates the date | sources corrected |
| F-7 | kr-use-syllables 배, 하, 호 | added 2019 (upper bound), "exact amendment not isolated" | 제2012-533호 table: "바, 사, 아, 자" / "허"; 제2013-30호 (시행 2013-03-01): "바, 사, 아, 자, 배" / "허, 하, 호" (bold; 신·구조문대비표 confirms) | `added: 2013-03-01`, `instrument-amendment`; 배 = 택배 per MOLIT 2015-01-12 (agency statement) |
| F-8 | kr-use-syllables motorcycle_legacy | 28 syllables, undated | 2005-2020: 14 (printed with 라 twice); 제2020-344호 (2020-04-20) removes the duplicate; 제2023-624호 (2023-10-30) adds 거 … 허 (28) | dated `history` rows |
| F-9 | kr-authority-marks | 17 rows, floor 2012 from 세종 | 2005-334, 2008-243, 2009-812, 2010-300 print 16 marks; 제2012-267호 (시행 2012-07-01) adds 세종 ("세종특별자치시가 신설됨에 따라 …") | floor 2005; 세종 `added: 2012-07-01` |
| F-10 | 강원, 전북 rows | renamings "not sourced here" | 법률 제18875호 (시행 2023-06-11); 법률 제19214호 (시행 2024-01-18) | sourced |
| F-11 | kr-temporary-long, kr-temporary-short-plate | 5 digits since 2009 | 제2025-121호 reason statement item 4: "임시운행허가 기간이 11일 이상인 경우 … 번호 자리수를 4자리에서 5자리로 확대 (안 별표 9, 별표 10)"; 부칙 "별표 9, 별표 10의 개정규정은 발령 후 9개월이 경과한 날부터"; 2023 zip draws 임0123 / 임 1234 | start 2025 (2025-12-16); **new** ended 4-digit series |
| F-12 | kr-diplomatic-long characters | digits 55 mm | Annex 8 dimensions only the stacked word (16.5 / 8.0+26.0 / 10.0 / 23.5+9.0 / 17.0); digits undimensioned (≈60 on the sheet); glyph sheets 39.5 x 65 | corrected |
| F-13 | kr-motorcycle-2026 `regex_strict` | `\A[1-9]\d{5}\z` | Art. 5(2): type digit 1-9 AND use digit 1-9; Annex 15-2 draws line-1 digits 1-9 only | `\A[1-9][1-9]\d{4}\z` |
| F-14 | kr-motorcycle-city layout | line 2 = 51 mm | Annex 13: line-2 cells 51 high, digits 45, 가 30; 15 / 40 / 35 x 4 | both recorded |
| F-15 | kr-electric | 7-character mark, conflict with the field logged | confirmed in every version since 2018 (proviso names Annex 18); 2025-121's change to Annex 18 item 1 is only the hole proviso ("봉인 체결용 홀을 제외한" dropped after the seal ended); drawing shows Annex 2's 96 mm cell as 60 + 36 gap | kept; evidence and notes deepened |
| F-16 | kr-corporate-green characters | "DERIVED … confirm against the corporate-plate annex" | no corporate annex exists (Art. 2(2) lists none) | basis rewritten |
| F-17 | seal (봉인) | absent | 자동차관리법 제10조 "붙이고 봉인을 하여야 한다" until 2025-02-20; 법률 제20339호 (in force 2025-02-21) removed it; notice seal article (2005-2025) and 별표 17 (2010-2025) | `common.seal` |
| F-18 | history before 1996 | "Pre-1996 formats … L4" | Rule 1962 (province + class number), 1968 (영/관/자 + one-digit class), 1972 SOFA plate, 1973 delegation, 1987 | `common.history` (no serial grammar printed, so not series) |
| F-19 | typeface | "font … §6" (none recorded) | annexes draw every glyph with dimension chains; no named font | `common.typeface` |
| F-20 | Annex 1/5 glyph sets, commercial annexes | — | Annexes 1 and 5 draw 33 syllables (no 하, 호); Annexes 3, 4, 6 draw 16 marks (no 세종) and 바 사 아 자 (no 배): the drawings were not updated after 2012/2013 | recorded in characters notes (a render of 세종 or 배 on those plates cannot be taken from the notice) |
| F-21 | emergency 998-999 | "not claimed by this series" | Art. 5(1) 긴급자동차 (경찰차, 소방차) 998~999 from 2021-11-01; 2025-121 reason item 2: electric emergency vehicles take it too | **new** `kr-emergency-2021` |
| F-22 | Annex 16 | listed, no series | 210 x 115, date line, 5 digits, 소공동장 | **new** `kr-motorcycle-temporary` |
| F-23 | construction machinery | "a different statute … not modelled" | 건설기계관리법 시행규칙 별표 2 (2022-11-26): "“0”은 건설기계, “12”는 기종번호, “가 4568”은 일련번호"; 1976-2022 regional plates (11 → 17 marks) | **new** `kr-construction-machinery-2022`, `-regional`; decode rows |
| F-24 | film plate colours | partial CMYK | Annex 2-2 pp. 53-2, 54-2 full CMYK table (characters C73 M67 Y65 K80; film ground KS T 3507 + CMYK C2 M1 Y1 K0) | `colour_table` |
| F-25 | geometry | none | corners 4-R12/4-R10/4-R8; holes per plate; film code (Art. 3-2); retroreflection (Art. 3(2)1) | `common.plate_geometry`, `film_marking`, `retroreflection` |

Every first-wave claim not listed was re-read and stands: the Art. 4 colour values (paint CIELAB/Munsell, film chromaticity corners, corporate CIELAB; hexes recomputed), the Art. 5(1) table, the Art. 6 list and proviso, the 2019-09-01 / 2020-07-01 / 2024-01-01 / 2026-03-20 dates, every annex size, and the 520/335/440/210 cell chains.

## 3. Per series

Status: **V** verified unchanged · **C** corrected · **A** added (`status: awaiting_verification`, countersigner: null, per this directory's README).

| Series | Status | Settling source |
|---|---|---|
| kr-noncommercial-8-film | V (+ colour table, glyphs) | Annex 2-2 PDF p. 1; 제2019-89호 부칙 |
| kr-noncommercial-8-paint | V | Annex 2-1 PDF p. 1; 제2018-529호 부칙 제1조 |
| kr-noncommercial-8-heavy-film / -paint | C (enacting notice) | 제2021-202호 부칙 제1조 |
| kr-emergency-2021 | A | Art. 5(1) table; 제2021-202호 |
| kr-noncommercial-7-long | C (start 2006) | 제2005-334호 부칙 ①② (gazette) |
| kr-noncommercial-7-long-heavy | C (start 2006, end source) | same; 제2021-202호 |
| kr-noncommercial-short | C (evidence, citation) | zip Annex 1; Rule 2003/2004 texts; MOLIT 2014 |
| kr-noncommercial-large | C (citation, layout) | zip Annex 5 |
| kr-regional-noncommercial | C (end evidence) | Rule 2003-11-22 제6조; MOLIT 2014 |
| kr-commercial-long | C (start 2006) | zip Annex 4; 제2005-334호 |
| kr-commercial-short / -large | C (start 2006 upper bound, layout) | zip Annexes 3, 6 |
| kr-electric | V (deepened) | Annex 18 PDF; 2023-954 Annex 18; 제2018-529호 proviso |
| kr-corporate-green | C (basis) | Art. 2(2); 제2023-954호 |
| kr-diplomatic-long | C (characters, start) | zip Annex 8; 요령 제5조③ |
| kr-diplomatic-short | C (start, citation) | zip Annex 7 |
| kr-temporary-long / -short-plate | C (start 2025-12-16) | 제2025-121호 reasons item 4, 부칙 |
| kr-temporary-long-4digit / -short-plate-4digit | A (ended 2025) | 2023-954 zip Annexes 9, 10 |
| kr-temporary-shortterm | C (start 2006, width note) | zip Annexes 11, 12 |
| kr-motorcycle-2026 | C (regex_strict) | Annex 15-2 PDF; Art. 5(2) |
| kr-motorcycle-city | C (start 2006, layout, syllable dating) | zip Annexes 13-15 |
| kr-motorcycle-temporary | A | zip Annex 16 |
| kr-construction-machinery-2022 | A | 건설기계관리법 시행규칙 별표 2 |
| kr-construction-machinery-regional | A (ended 2022) | 1976 별표 3 … 2022 제1125호 |

## 4. Decode tables

**kr-use-syllables.yml** — 8 sets, 110 syllable entries:

| Set | Rows | Tier |
|---|---|---|
| non_commercial | 32 | instrument-in-force (floor 2005-10-31, gazette text of 제2005-334호) |
| commercial_general | 5 | 4 instrument-in-force; 배 instrument-amendment (2013-03-01); 배 = delivery is agency-stated |
| rental | 3 | 허 instrument-in-force; 하, 호 instrument-amendment (2013-03-01) |
| diplomatic | 7 words | instrument-in-force |
| motorcycle_legacy | 28 (history: 14 → 28) | instrument-amendment per row group |
| motorcycle_current | rule (syllable + digit 1-9) | instrument-in-force |
| construction_machinery_serial | 35 (new) | instrument-in-force (건설기계 별표 2) |

**kr-authority-marks.yml** — 17 car-notice rows (16 instrument-in-force from 2005; 세종 instrument-amendment 2012-07-01; 강원/전북 renamings statute-sourced) + 17 dated construction-machinery rows (new; Rule annexes 1976-2013, instrument-dated). No row was removed or renamed.

## 5. What a render needs, and what the data now holds

| Need | Notice gives it? | In the data |
|---|---|---|
| Plate outline, tolerance | yes, every annex ("허용 범위: ± 0.5mm") | yes, per series |
| Cell chains, character heights | yes (layout sheets) | yes, per series |
| Corner radii | yes, "4-R12 4-R10 4-R8" (registration plates); R10/R6.5 (2026 motorcycle) | `common.plate_geometry`, per series where read |
| Holes | yes (Ø10, Ø7 x 9 oblong, positions) | `common.plate_geometry`, per series |
| Typeface | no named font; **every glyph is drawn with dimension chains** | `common.typeface` (inventory, cells, strokes); per-glyph tables kept with the sources |
| Colours | paint: CIELAB + Munsell (Art. 4(4)가); film: KS T 3507 corners + CMYK (Annex 2-2); EV: PANTONE/CMYK (Annex 18); corporate: CIELAB; construction: CIELAB | all recorded; hexes are cielab-derived or marked approximate |
| Taegeuk band, hologram, KOR | yes, dimensioned (Ø36.5, Ø22.6, 42.3 x 17) and coloured | `kr-noncommercial-8-film.design` |
| Glyphs not drawn | 세종 (commercial annexes), 배 (commercial), 하/호 (Annexes 1, 5) | noted per series |

## 6. Native input (documented gap, not fixed)

The regexes match the digit skeleton only, so "12가 3456" typed natively matches nothing. `common.native_input` in `plates/kr.yml` sets out what a matcher needs. Every series has `hangul_field.position` (counting an authority mark as one position), `after_skeleton_digits`, `length`, and `values` (a named set in `kr-use-syllables.yml`) or `fixed_value`. Where present, `authority_mark_field` / `local_name_field` decode against `kr-authority-marks.yml`. Making the regexes themselves carry Hangul would need a per-jurisdiction `serial_alphabet` (as ru.yml does for Cyrillic), which is a schema decision this pass did not make.

## 7. Open questions, ranked by how much they matter to a reader of the public page

1. **EV plates: seven or eight characters?** The instrument says seven (Annex 18 = Annex 2; Art. 5(1) proviso). Field photographs commonly show eight. No MOLIT statement addresses it. Asking MOLIT (자동차운영보험과) is an owner decision.
2. **The 2003 notice that removed the region from private plates** was not found. The month (January 2004) rests on a 2014 MOLIT briefing. The gazette's 2003 issues could be browsed by date.
3. **1996 two-digit class code.** Only ko.wikipedia (tagged) supports it in the data. A MOLIT explainer (KOGL Type 4, so kept out of the files) agrees. No 1995-96 notice was reached; a private copy of the notice history exists but was not used.
4. **Pre-2004 regional plate colours and sizes** are unsourced. The hexes in `kr-regional-noncommercial` are explicitly placeholders.
5. **The diplomatic digit allocation** (does 321-678 encode a mission?) is not public. A US source says US Embassy plates begin 001; that is not used.
6. **Short-term temporary plate width.** Annex 11 draws 6 digits and Annex 12 draws 5. No width is fixed.
7. **SOFA plates after 1973** and the SOFA article itself were not read.
8. **Construction-machinery regional plate sizes before 2010** are "[그림 생략]" in the archive.

## 8. Failures (exact)

- `https://www.law.go.kr/DRF/lawService.do?OC=test&…` → "사용자 정보 검증에 실패하였습니다." (2026-11-26).
- law.go.kr annex PDFs/HWPs for Annexes 1, 3-16 in every version since 2012 → one-line stubs. Solved via the version attachment zip.
- `lsInfoR.do` with `nwJoYnInfo=Y` for the 44 Rule versions 1962-1986 → 608-byte error page. Solved with `nwJoYnInfo=N`.
- Rule and construction-machinery annex drawings before 2010 → "[그림 생략]".
- usfk.mil SOFA PDFs → HTTP 403. web.archive.org → HTTP 429.
- archives.go.kr record for 건설교통부고시 제1998-2호 → placeholder viewer page (listing only).
- molit.go.kr originals → 307 then timeout. Press items were read via korea.kr.
- Gazette title searches for a 2003 region-less notice → none.

## 9. Sources (principal URLs; the full index with every flSeq is in the working folder)

- Notice, in-force version: https://www.law.go.kr/LSW/admRulInfoP.do?admRulSeq=2100000268520 (version list: POST https://www.law.go.kr/LSW/admRulHstListR.do admRulSeq=2100000256300)
- Annex zip (2025-676): https://www.law.go.kr/LSW/flDownload.do?flSeq=159059441 ; (2023-954): flSeq=136950761 ; 2025-121 reasons: flSeq=150966167
- 2008-243 text: https://www.law.go.kr/LSW/flDownload.do?flSeq=1790135
- Gazette 제2005-334호: https://www.gwanbo.go.kr/ezpdf/customLayout.jsp?contentId=00000000000000001319036313876000&tocId=00000000000000001319036319074000&isTocOrder=N ; 제2004-363호: contentId=00000000000000001319032961727000 ; 제2006-431호: contentId=00000000000000001319074533454000
- 자동차관리법 before/after the seal: https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=254117&efYd=20250217 , https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=260605&efYd=20250221
- Enforcement Rule history: https://www.law.go.kr/법령/자동차관리법시행규칙 (lsiSeq per version, e.g. 4334 = 2003-11-22, 65669 = 2004-12-06, 44316 = 1962, 44320 = 1968)
- 건설기계 별표 2: https://www.law.go.kr/LSW/flDownload.do?flSeq=171342327 ; 1976: https://www.law.go.kr/LSW/lsInfoP.do?lsiSeq=35823
- MOLIT (KOGL Type 1): korea.kr newsId 148789780, 148837515, 156433912, 156545967, 156597600, 156749686; briefing 148780884 (no KOGL mark, one fact).
