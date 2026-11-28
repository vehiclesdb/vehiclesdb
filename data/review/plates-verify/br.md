---
jurisdiction: br
data_files: [plates/br.yml, plates/_decode/br-uf-letter-ranges.yml, plates/_decode/br-mercosul-conversion.yml, plates/_decode/br-plate-categories.yml, plates/_decode/br-licensing-calendar.yml]
gate: L3
researcher: first-wave plates research (passes 1 and 2, 2026-08-02)
verifier: br verification pass (2026-11-28), independent of the first wave
verified_at: 2026-11-28
base: 152282e
---

# Brazil (br) plates — PRD-PLATES §5.3 verification dossier

- Date: 2026-11-28. Agent: br-verify (Opus), with Sonnet sub-agents for fetching, PDF text extraction and table transcription. Every number used in the data was read by the verifier in the instrument text or page image, or is quoted from a sub-agent's verbatim excerpt whose file was checked.
- Status: COMPLETE for the 11 original series; 2 series added; 4 decode tables added; open questions at the end.
- Working folder (raw bytes, text extractions, per-agent FINDINGS with URL, time, status, size and sha256 for every file): `~/vehiclesdb-plates-inbox/br-2026-11-28/` (`VERIFICATION.md`, `sources/INDEX.md`).

## 0. What changed the picture

1. **The PNU instrument was online all along.** Passes 1 and 2 had Res. CONTRAN 754/1991 only by title. SENATRAN publishes a zip of every CONTRAN resolution up to 1998 (`res_ant_1998_new.zip`); 754/91, 755/91, 756/91 and 835/97 are in it. 754/91 prescribes the three-letter/four-digit grammar, the tarjeta, the character-width tables and a rollout limited to states connected to RENAVAM, and revokes Res. 742/1989. 742/1989 itself is still missing. The 1986 legal root (Decreto 93.861, "7 (sete) caracteres") and every wording of the Regulamento's art. 122 since 1968 are on Planalto.
2. **The letters still name a state, in both systems.** Pass 2 said the UF → range table "was not found published" and that the Mercosul combination carries no geography. No federal table was found this time either, but the state authorities state their blocks: Detran-PR 2022 "A continuação das placas liberadas é de SDP-0A01 à SFO-9J99"; Detran-PR 2024 "recebeu da Secretaria Nacional de Trânsito (Senatran) a liberação de uma nova sequência ... TAI a TAZ e de TBA a TBZ". The table now exists, with a tier on every row.
3. **Diplomatic blue plates are 1997, not 2008.** Res. 835/1997 is in the same archive.
4. **The two-letter yellow plates are now sourced.** Decreto 66.199/1970, 69.099/1971 and 82.925/1978 (whose Anexo V strikes CU, KU and QU) give the grammar; Res. 99/99 ends it.

## 1. Instruments read

| Instrument | Read | Via |
|---|---|---|
| Res. CONTRAN 969/2022 (text) and Anexos I-III | **in full**, text layer; Figuras 2-7 from page images | gov.br SENATRAN PDFs (`…/@@display-file/file`); the DOU page 404s from here |
| Res. 741/2018, 742/2018, 745/2018 | **in full** (verifier) | gov.br |
| Res. 510/2014, 527/2015, 553/2015, 590/2016, 620/2016, 729/2018 (original and two consolidated copies), 733, 748, 770/2018, 780/2019 with Anexos, 786, 792/2020, 887/2021; Deliberações 169, 173, 174, 175 (2018), 176 (2019), 183 (2020), 260 (2022) | in full (sub-agent text; verifier spot-checks of 729, 748, 780) | gov.br |
| MERCOSUR/GMC/Res. 33/14 | in full, **Spanish** | Argentine Boletín Oficial 33086 (argentina.gob.ar) |
| MERCOSUR/GMC/Res. 12/17 | in full, Spanish, OCR layer | Uruguayan decree dossier (presidencia.gub.uy) — a republisher |
| GMC 33/14 and 12/17, Portuguese | **not re-read** (Wayback HTTP 429; normas.mercosur.int 403) | — |
| Res. 231/2007 (as published and DENATRAN-consolidated), 241/2007, 309/2009, 372/2011 | in full | gov.br (the Wayback copies the file cited could not be re-fetched) |
| Res. 45/1998, 09/1998, 99/1999, 56/1998, 127/2001 | in full | gov.br |
| Res. 754/1991, 755/1991, 756/1991, 835/1997, 493/1975, 793/1994, 771/1993 | in full (754 and 835 by the verifier) | gov.br pre-1998 zip; 754/91 original wording also via a Câmara "legislação citada" republication |
| Res. 742/1989, 749/1990, 813/1996; DENATRAN Portarias 06/89, 07/89, 19/91; Res. 457/72, 518/77, 541/78 | **not found** (titles from DENATRAN's *100 anos* catalogue) | — |
| Decreto 62.127/1968 arts. 93-100, 122 (all wordings) and Anexos III and V; Decretos 66.199/1970, 69.099/1971, 82.925/1978 (+ Anexo V), 88.686/1983, 93.861/1986; Lei 5.108/1966 | in full; annexes from page images (verifier read Anexo III table, the 1968 plate drawing and the 1978 Anexo V) | planalto.gov.br |
| CTB (Lei 9.503/1997) arts. 115, 116, 120, 130, 131, 221, 230, 330 and the amending Leis 12.694/2012, 13.154/2015, 13.281/2016, 14.157/2021, 14.599/2023 | in full | planalto.gov.br |
| Res. 110/2000 (licensing calendar), 95/1999, 805/2020 | in full | gov.br |
| Res. 957/2022 (collector vehicles), 1.017/2024 (tractors) | in full | gov.br |
| Res. 286/2008 consolidated with 342/2010 | in full | gov.br |
| CONTRAN resolutions 960-1033 (2022-2026), 95 files | searched for amendments to 969, 957, 110 | gov.br |
| SENATRAN portarias 2021-2026 | listings; two read (566/2026, 237/2023: company accreditations) | gov.br |
| State authorities: Detran-PR (2020, 2022, 2024), Governo do Paraná, Detran-ES (2011, 2019), Detran-MS (2021), estado.rs.gov.br, Serpro | in full | state sites |
| pt.wikipedia "Placas de identificação de veículos no Brasil" rev 72024560 and live rev 73053032 | tables extracted (secondary-wikipedia) | Wikipedia API |

## 2. Findings (applied in the PR)

| # | Where | The file said | The source says | Changed to |
|---|---|---|---|---|
| F-1 | `instrument.transition_chain` | "Res. 745 … OR nº 742 of the same date … NUMBERING DISCREPANCY … Neither text was fetched" | Res. 742/2018 "Referenda a Deliberação nº 174 … que restabelece a vigência das Resoluções CONTRAN nº 729 … e nº 733"; Res. 745/2018 "Referenda a Deliberação nº 175", adds § 4-A, rewrites 1.7.1 c) and 1.8.1 | two entries, both read |
| F-2 | `transition_chain` | 510/2014 → 729/2018 with nothing between; 780 entry "FIRST instrument to spell the arrangement" | 527/2015, 553/2015, 590/2016 (revokes 510), 620/2016; Deliberações 169, 173, 174, 175 (2018 suspensions); 176/2019; 786, 792/2020; 887/2021; Deliberação 260/2022 | eleven entries added; 780 entry corrected (741/2018 is first, as the series notes already said) |
| F-3 | `previous_standard`, `br-pnu-standard-1990` | 742/1989 "TEXT COULD NOT BE RETRIEVED"; start 1990 "the SOFTEST claim"; rollout "through the whole decade" | Res. 754/91 art. 1 (grammar), art. 4 ("só será iniciada nas Unidades da Federação já informatizadas, ligadas à Central RENAVAM"), art. 9 (742/89 models "somente … até 30 de junho de 1991"), art. 10 (revokes 742/89, 749/90); Decreto 93.861/1986; Governo do Paraná "Em 20 de fevereiro de 1990 foram concedidas as sequências de AAA-0001 a BEZ-9999" | `previous_standard.origin` added; period_evidence `agency-stated-date`; 742/89 still unread |
| F-4 | `common` fact 4, `region_encoding` on 5 Mercosul series and the PNU series | `region_encoding: none`; UF → range table "NOT found published … not reproduced here from secondary compilations" | Detran-PR 2020/2022/2024, Detran-ES 2011/2019, Detran-MS 2021: blocks released by DENATRAN/SENATRAN per state, Mercosul blocks included ("SDP-0A01 à SFO-9J99") | `region_encoding: { type: first-registration-state-block, decode: br-uf-letter-ranges }`; new table |
| F-5 | `common.fifth_character_rule` | A-J ⇏ converted, supported by Wikipedia's "0A01 … 9J99" | Detran-PR 2022: native block SDP-SFO runs 0A01-9J99 (519,948 = 52 × 9,999) | `native_blocks_authority` added; no `regex_strict` added (practice, not instrument) |
| F-6 | `br-pnu-diplomatic-2008` period | start 2008 (Res. 231/2007), "Before that these vehicles carried a SEPARATE format — the corps letters CC, CD or CMD followed by four digits" | Res. 835/97 art. 1 § 2: plates "previstas na Resolução CONTRAN nº 754/91, terão o fundo na cor azul e os caracteres na cor branca, as combinações alfanuméricas serão as adotadas em cada unidade de federação", codes CMD/CD/CC/OI/ADM/CI replacing "Município/UF"; revokes 457/72, 518/77, 541/78 | start 1997; id kept; pre-1997 format recorded as unread (457/72 etc.) |
| F-7 | `br-pnu-standard-1990` tarjeta | "Character heights 5.5-7.0 mm per Anexo item 6" | Res. 231/2007 item 6 prints per-letter WIDTHS (A 7.0 … I 1.5 … Z 6.5); Res. 241/2007 item 6: "Para veículos especificados no Item 1 - h=14 / … Item 3 – h=12"; 754/91: h = 14, d = 1,5 | corrected; `common.fonts.pnu_tarjeta` |
| F-8 | PNU `experiencia-fabricante` variant | green for both | Decreto 62.127/1968 Anexo III and Res. 45/98 item 5: "Fabricante azul Branco"; merged into green only by 231/2007 | note on the variant; `br-plate-categories` era rows |
| F-9 | PNU RAL note | RAL table only in 45/98; 231 "CHARACTERS only" | original 231/2007 and 241/2007 print all six RAL codes, headed "para placas pintadas" in 241; 372/2011 cut item 11 to BRANCA 9010 / PRETA 9011 | note corrected |
| F-10 | `br-pnu-official-1990` | — | Res. 756/91: public companies and mixed-capital companies take PRIVATE plates; autarchies and public foundations take official ones | added |
| F-11 | `br-mercosul-uf-brasao-2018` | "a design regime with an instrument at both ends" | Deliberação 169 (22-03-2018) suspended 729 for 60 days; Deliberação 173 (18-10-2018) suspended it again until 174 (29-10-2018); 745/2018 allowed the municipal flag instead of the arms | notes |
| F-12 | `br-mercosul-collection-national-2022` | created by 969/2022 | first created by Res. 887/2021 (in force 01-06-2022), narrowed to originals by Deliberação 260/2022; eligibility Res. 957/2022 (30 years; original = 80/100 points; CVCOL valid 60 months) | notes and sources |
| F-13 | `instrument.supranational` | GMC 33/14 "read by local OCR … paraphrased" | Spanish text layer (Boletín Oficial): all dimensions and colours match; annex items 1, 12, 13 require a diffractive foil and a sine wave, Brazil's 969 Anexo I 2.2.3 says "sem efeito difrativo"; GMC 12/17 made the colour table optional | `brazil_departs_from_gmc`, `gmc_12_17` |
| F-14 | `common.security_elements_current` | QR "16-22 mm square"; no film performance; no geometry beyond the band | Anexo I 3.5.1-3.5.3 (QR content), gov.br "Consultar Placa Veicular" (what it returns); Tabelas IV-V; Figura 4 CMYK; Figuras 2, 3, 5 dimension chains | `qr_content`, `film_performance`, `print_colours`, `geometry_400x130`, `geometry_200x170` |
| F-15 | (new) `br-two-letter-1970`, `br-two-letter-motorcycle-1971` | pre-1990 not modelled | Decreto 66.199/1970 art. 122 ("dois (2) caracteres … de vinte e cinco (25) letras … um número de quatro algarismos"); 69.099/1971 (motorcycles: two letters + three digits); 82.925/1978 (26 letters; Anexo V without CU, KU, QU); Res. 99/99 (re-plating by 31-12-1999) | two ended series, `regex_strict` excludes CU/KU/QU |
| F-16 | (new) `common.history` | — | Decreto 62.127/1968 art. 122 original (state letter + municipality pair + serial; "B-7A-857"); Anexo V state letters | history, not a series |
| F-17 | `special_plates` | military, judicial, authorities | CTB § 4 / § 4-A and Res. 1.017/2024 (tractors carry no plate); CTB art. 116 (Lei 14.599/2023); the joint CNJ/CNMP/CONTRAN regulation under § 7 not located | `tractors_and_machines`, `police_reserved`; judicial note |
| F-18 | (new) `_decode/br-licensing-calendar.yml` | — | Res. 110/2000 art. 1 table (1-2 Sep; 3-5 Oct; 6-8 Nov; 9-0 Dec) as outer limits; art. 2 for out-of-state enforcement | new table; state calendars explicitly not modelled |

Verified unchanged: LLLNLNN and its first appearance in Res. 741/2018; the conversion table and the A-J sentence of both 741/2018 and 969/2022; every Mercosul dimension, Pantone, font and position in Anexo I; the black collector plate; the bronze representation plates (350 × 160 mm); the transition dates (1 Sep 2018, the 748/2018 cronograma, 30 Jun 2019, 31 Jan 2020); PNU issuance end 2020 (now also Deliberação 176/2019); PNU grammar, dimensions and the width table; the 2012 motorcycle plate.

Checked for 2025-2026 changes: no act amends Res. 969/2022 (SENATRAN status table to Res. 1033; resolutions 960-1033 searched). Res. 1.017/2024 (tractors) and Lei 14.599/2023 (CTB § 4-A, art. 116) are the only plate-relevant changes since 2023 found. Res. 1.032/2026 (vehicle identification inspection) was not read.

## 3. Series

- **Added (2):** `br-two-letter-1970` (standard, 1970-1999, `LL-9999`), `br-two-letter-motorcycle-1971` (motorcycle, 1971-1999, `LL-999`). Both `matching: strict` with a `regex_strict` that excludes the pairs CU, KU and QU.
- **Matching changed:** none of the existing regexes. `br-pnu-diplomatic-2008` now starts 1997, which changes its period, not its regex. `region_encoding` changed on six series (five Mercosul series and the PNU standard series).
- **Nothing renamed or removed.** 13 series (was 11).
- **I-11:** the two new series, the four decode tables and the render facts added from Figuras 2-6 are NEW claims by this verifier, not re-derivations of the researcher's. Under the README's rule they await an independent countersignature; the model passes (#440, #442, #443) shipped their additions the same way.

## 4. Decode tables (new)

| table | rows | evidence |
|---|---|---|
| `br-uf-letter-ranges.yml` | 239 ranges (27 UFs) + 4 unallocated + 1 partial block | official-state 6, official-state-partial 2, press 26, secondary-wikipedia 205 (rev 72024560) |
| `br-mercosul-conversion.yml` | 10 | instrument (Res. 969/2022 Anexo II; history 741/2018, 780/2019) |
| `br-plate-categories.yml` | 7 (Mercosul) + 13 (231/2007) + 5 + 3 related (45/98 era) + 6 (1968) | instrument; one row inferred and labelled; the 754/91 table is unread and says so |
| `br-licensing-calendar.yml` | 4 | instrument (Res. 110/2000) |

## 5. What a render needs, and where it now is

- **Mercosul plate:** 400 × 130 ± 2 mm and 200 × 170 ± 2 mm, 1 ± 0.2 mm; band 30 × 390 / 30 × 196, Pantone 286 (C100 M60 Y0 K6); BRASIL in Gill Sans Standard Bold Condensed 50 Interletrado, voided white; emblem 32 × 22 / 25 × 20, Pantone 286 + 347 (C100 M0 Y79 K9), left end at 15 mm (motorcycle: on the corner bisector); flag 28 × 20 / 23 × 16 at 4 mm (Pantone 356C, 286, 3945C with CMYK); BR sign Gill Sans, 20 × 20 at 3 mm; characters FE Engschrift 65 / 53 mm, stroke "proporcional ao padrão da tipologia", widths per Figuras 2-3; the 400 mm character row's dimension stations 18 | 46.5 | 59 | 46.5 | 18; fixing slots 85 mm either side of centre; corners R13 / R8.6 with an embossed rim; QR 16-22 mm (17-23 on black); watermark Ø 15 mm every 72 mm; inscriptions "MERCOSUR BRASIL MERCOSUL" Gill Sans 5 mm in the Tabela VI Pantones; film chromaticity and retroreflection boxes. **All now in `br.yml` (`common.security_elements_current`, `common.fonts`).** Not given by any instrument: per-glyph drawings (FE Engschrift is named, not drawn) and the motorcycle character layout (Figura 2 leaves the field empty).
- **PNU:** 400 × 130 (max 440 × 143, min 360 × 117 per 45/98), characters 63 mm, stroke 10, full width table; motorcycles 187 × 136 (42 mm) then 200 × 170 (53 mm); tarjeta characters 14 / 12 mm with the letter-width table; RAL for painted plates and CIE boxes for film. Glyphs: "Mandatory" from 2007; before that DENATRAN supplied 1:1 drawings on request. **In the data.**
- **Two-letter plates:** 400 × 160 mm and the colour table come from the 1968 annex, whose 1970 replacement was not obtained; recorded with that caveat; no glyph geometry claimed.

## 6. Open questions, ranked by what they matter to a reader of the public page

1. **A federal source for the state letter ranges.** 205 of 239 rows rest on a Wikipedia revision whose tables were later removed. The archived SINESP Cidadão page the article cites (2014) and DENATRAN's archived FAQ could not be fetched (Wayback HTTP 429 from this network, queued in `wb-queue.tsv`). The 24 states other than PR, ES and MS returned nothing official to light searching. Blocks released after April 2026 are missing.
2. **Res. CONTRAN 742/1989**, the first three-letter plate instrument, and DENATRAN Portarias 06/07 of 1989. Needed for the first-issue design (1990-1991) and to confirm the plate colour scheme of 754/91, whose colour table did not survive in the archive copy.
3. **Mato Grosso do Sul's blocks between QAA-QAZ and REW** (Detran-MS calls QA the last block before REW; Wikipedia dates QA to 2014 and shows nothing until 2021) and **Minas Gerais's first block start (GKJ vs GKL).**
4. **Pre-1997 diplomatic plates** (Res. 457/72, 518/77, 541/78) and the 1970 replacement Anexos III and V (colours and dimensions of the yellow plates; which letter the 25-letter alphabet left out).
5. **The motorcycle character layout** (3 + 4 on two lines) is still photographic only.
6. **A fifth character outside A-J** has never been seen; if SENATRAN ever issues one, the native series need nothing, but any consumer treating A-J as universal would break.
7. The Portuguese texts of GMC 33/14 and 12/17 (Spanish read).

## 7. Sources

Every source is cited per claim in the data files. The full list, with fetch time, status, size and sha256, is in the per-agent FINDINGS files under `~/vehiclesdb-plates-inbox/br-2026-11-28/sources/` (index: `sources/INDEX.md`).
