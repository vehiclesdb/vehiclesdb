---
jurisdiction: in
data_files: [plates/in.yml, plates/_decode/in-state-codes.yml, plates/_decode/in-rto-codes.yml, plates/_decode/in-diplomatic-missions.yml]
gate: L3
researcher: first-wave plates research (2026-08-02)
verifier: in verification pass (2026-11-26), independent of the first wave
verified_at: 2026-11-26
base: 0e1ff7d
---

# India (in) plates — PRD-PLATES §5.3 verification dossier

- Date: 2026-11-26   Agent: in-verify (Opus)   Wave: plates verification, six-largest-markets programme
- Tool: web (curl with a generic User-Agent; Internet Archive items and Wayback; e-Gazette; WebSearch); six parallel researchers for the registering-authority table
- Status: COMPLETE for the series and the State-code table; the RTO table is as complete as reachable sources allow (per-State status in §3); open questions in §6
- Feeds: vehiclesdb `plates/in.yml` and its decode tables; gem bundle; the India plate page family (per-State and per-RTO pages, colours and classes, BH, how to read a plate), validator and renders

## 0. The finding that changes everything

The first wave believed the instrument that fixes every Indian mark — the State-code notification **S.O. 444(E) of 12 June 1989** — was not online, so 38 of 40 State-code rows were "corroboration-only" and the composition of the ordinary mark was "reconstructed". **It is online**: the Internet Archive's Gazette of India collection holds Extraordinary No. 339 of 12 June 1989 (item `in.gazette.e.1989.1182`), and S.O. 444(E) is on pp. 33-35, Hindi and English. Read from the page images, it settles three things the file had wrong or unsourced:

1. **The composition is in the instrument** (para 1-2): State letters + "the code number of the Registering Authority to be allotted by the State Government" + a number "not exceeding four figures"; when the number reaches 9999 the next series begins with "alphabet 'A'", then 'B', "until all the alphabets, excluding 'I' and 'O' are exhausted". The first series has **no letter**; I and O are **never** series letters.
2. **The 1989 colours were the reverse of what the file said**: private **white on black**, transport **black on white**, Rent a Cab **yellow on black**, temporary **red on yellow**, dealers **white on red**. Rule 50(2)(d) (G.S.R. 221(E), 28-3-2001; compliance under G.S.R. 901(E) by 1-2-2002 / 1-7-2002) introduced today's black-on-white / black-on-yellow. The two instruments contradicted each other until **S.O. 2339(E) of 14 July 2020**, an eleven-row colour table the first wave had not seen.
3. **The full amendment chain** of the Table, 1992-2024, with dates the first wave had as folklore (Chhattisgarh and Uttaranchal 30-11-2000; Jharkhand 5-1-2001; Telangana TG 2-6-2014 → TS 9-6-2014 → TG 12-3-2024; DD/DN 26-1-2020).

### What was read, and how

| Instrument | Read | Via |
|---|---|---|
| S.O. 444(E), 12-6-1989 (State codes, composition, colours) | **in full**, page images, English + Hindi | Internet Archive, Gazette Extra. No. 339 |
| S.O. 827(E) 1992; S.O. 1080(E) 2000; S.O. 14(E) 2001 | in full (OCR of the scans) | Internet Archive gazette items |
| S.O. 606(E) 2007; S.O. 1401(E) 2012; S.O. 1324(E) and 1486(E) 2014 | **not read**; effect and dates from the Casemine consolidation's footnotes (1486(E) also quoted in a 2014 High Court judgment) | republisher |
| S.O. 4262(E) 2019; S.O. 295(E) 2020; S.O. 2339(E) 2020; S.O. 1306(E) 2024 | in full | MoRTH via Wayback; e-Gazette; cgtransport.gov.in |
| CMVR 1989 as made (G.S.R. 590(E)), rules 50-51 | in part (rules 47-55 page), page image | Internet Archive |
| G.S.R. 338(E) 1993; G.S.R. 221(E) 2001; G.S.R. 901(E) 2001 | in full for the rule 50/51 text (OCR) | Internet Archive |
| CMVR consolidated chapter III (MoRTH) | in full for rules 47-54 (stale: lacks 50(2A), 50(8)) | Wayback 2021 and 2023, byte-identical |
| G.S.R. 749(E) 2018; G.S.R. 594(E) 2021; G.S.R. 879(E) 2022; G.S.R. 240(E) 2021; G.S.R. 492(E) 2021; G.S.R. 703(E) 2022; G.S.R. 633(E) 2017; G.S.R. 682(E) 2020 | in full | MoRTH via Wayback; e-Gazette |
| HSRP Order 2018 (S.O. 6052(E)) incl. Annexure; S.O. 1759(E) 2020 | in full | MoRTH via Wayback |
| AIS-159 (ARAI, 2019) | in full | Wayback copy of hmr.araiindia.com |
| G.S.R. 417(E) 2025 (hydrogen, DRAFT) | in full | MoRTH via Wayback |
| MVA 1988 § 41(6), § 43, § 60 | first wave's India Code read; quotes re-checked against the file | India Code (Wayback) |
| G.S.R. 1162(E) 2018; S.O. 1018(E) 2019; MoD instruments (military) | **not read** (not located) | — |

## 1. Findings (applied in the PR)

| # | Where | The file said | The source says | Changed to | Source |
|---|---|---|---|---|---|
| F-1 | header, `instrument.state_codes`, `in-state-codes.yml` | S.O. 444(E) "NOT reached"; 38/40 rows corroboration-only | Gazette Extra. No. 339, 12-6-1989, pp. 33-35, on the Internet Archive | `reached: true`; 32 original rows `evidence: instrument`; full amendment chain with each instrument's read-status | S1, S3-S6, S9-S14 |
| F-2 | `common.mark_composition`, all ordinary series | "THE COMPOSITION ... IS IN NO RULE"; `composition_evidence: reconstructed` | S.O. 444(E) para 1-2 (quoted in the file) | `composition_evidence: instrument` | S1 |
| F-3 | ordinary-series regexes (6 series + the new ones) | at least one series letter required; exactly 4 digits; I/O not excluded ("no instrument excludes them") | para 2: first series has no letter, "not more than four figures", letters "excluding 'I' and 'O'" | `regex` `\A[A-Z]{2} ?\d{1,2} ?(?:[A-Z](?: ?[A-Z]){0,2} ?)?\d{1,4}\z`; `regex_strict` letters `[A-HJ-NP-Z]`, number `(?!0{1,4}\z)\d{1,4}` | S1 |
| F-4 | `in-standard-1989` | black on white, 1989-2003 | proviso (d) "in other cases, in white on a black ground"; G.S.R. 901(E) non-transport compliance 1-7-2002 | **white on black**, 1989-2002; 1989 character sizes (65/15 letters, 90/20 numerals, 15 spacing) | S1, S2, S8 |
| F-5 | `in-transport-1989` | yellow (black on yellow), 1989-2003 | proviso (a) transport "in black on a white ground"; transport compliance 1-2-2002 | **black on white**, 1989-2002 | S1, S8 |
| F-6 | (new) `in-standard-2001`, `in-transport-2001` | — | G.S.R. 221(E) 28-3-2001 rule 50(2)(d): black on white / black on yellow; security plate deferred to 1-1-2004 | two ended series (2001-2003) | S7, S8 |
| F-7 | (new) `in-rent-a-cab-1989` | Rent a Cab not modelled | S.O. 444(E) proviso (e) "yellow on a black ground"; S.O. 2339(E) rows 3-4 (battery: black on green) | new `taxi` series + battery variant; the 2001-2020 conflict with rule 50(2)(d)(A) recorded | S1, S13 |
| F-8 | `in-temporary-2021` design | "NO COLOUR"; red-on-yellow "folklore" | proviso (b) 1989 "red on a yellow ground"; S.O. 2339(E) row 10 | red on yellow, sourced | S1, S13 |
| F-9 | `in-dealer-1989` design | "No colour is asserted" | proviso (c) dealers "white on a red ground" | white on red | S1, S13 |
| F-10 | `common.colours` | colours only from rule 50 and 50(2A) | S.O. 2339(E) para 2A TABLE (11 rows), quoted; row 9's "CD/UN/IOD" letters recorded as a probable slip | colour history 1989 / 2001 / 2018 / 2020 | S13 |
| F-11 | (new) `in-io-iod-2020`, `in-io-ioc-2020`; `in-un-1995` notes | UN for all organisations | G.S.R. 682(E) 29-10-2020: UN for UN bodies, IOD/IOC for other international organisations | two series; colour conflict for IOD (rule 77 blue/white vs S.O. 2339(E) row 9 light green) recorded | S15, S13 |
| F-12 | `in-diplomatic-cd-1989` notes | honorary consuls may add "CC (Honorary)" | G.S.R. 682(E) omitted that sentence from rule 76(8) | noted, dated | S15 |
| F-13 | `in-state-codes` TG/TS | TS 2014-2024; "that the superseded code read TS is ... corroboration-only" | TG inserted w.e.f. 2-6-2014 (S.O. 1324(E)), TS substituted 9-6-2014 (S.O. 1486(E); High Court judgment quotes it), TG 12-3-2024 | TG's one-week first life recorded as a withdrawn row | S9, S10, S14 |
| F-14 | `in-state-codes` JH | since 2000 (State creation) | S.O. 14(E): "14A Jharkhand JH", 5-1-2001 | since 2001 | S6 |
| F-15 | `in-state-codes` CG, UA | CG/UA "allotting amendment not reached" | S.O. 1080(E) 30-11-2000: "6A Chhattisgarh CG", "31A Uttaranchal UA" | instrument rows | S5 |
| F-16 | `in-state-codes` OD/OR, UK | "commonly dated to 2012, no primary"; UK undated | S.O. 1401(E) 21-6-2012; S.O. 606(E) 19-4-2007 (republished footnotes) | `instrument-republished` with dates | S9 |
| F-17 | `in-state-codes` DD | merger notification "S.O. 295(E) of 25 January 2020 ... NOT reached" | S.O. 295(E) is dated **22** January 2020, in force 26 January 2020; replaces entries 6A, 7, 8 | corrected and read | S12 |
| F-18 | `in-state-codes` Punjab | PB | English 1989 text prints "26. Punjab **PN**"; Hindi prints पी बी (PB) | PB kept; PN recorded as a misprint, not a code | S1 |
| F-19 | `common.hsrp_specification`, `in-standard-hsrp-2004` | Order paras 4-6 in outline | Order para 6(vi) table, (vii) "INDIA" in Arial Bold 10 at 45°, sticker drawing; S.O. 1759(E) BS-VI 1 cm green strip; AIS-159 tolerances, chromaticity, a later test-agency letter table | added; the two letter tables recorded as differing | S17-S19 |
| F-20 | `common.characters` | typeface: "fixed instead by the HSRP type-approval chain ... a recorded gap" | AIS-159 prescribes no typeface; Annex A 2.13 has each applicant submit its own glyph drawings | `typeface: NONE PRESCRIBED` | S19 |
| F-21 | `common.colours` | "NOT ONE of these instruments gives a chromaticity coordinate" | AIS-159 § 7.4 Tables 3-5: day/night polygons for white, yellow, green; sticker orange/blue/grey | polygons carried; `colour_spec: ais-159-table-3` on white/yellow/green HSRP series; hexes stay `observed` | S19 |
| F-22 | `common.mark_composition` (Delhi) | the Delhi class letter "No ... instrument was reached for it" | HSRP Order 2018 Annexure prints "DL 5C A 0068" | an instrument example of a one-digit office number + letter + one-letter series + zero-padded number; class meaning per row in in-rto-codes | S17 |
| F-23 | `in-bh-2021` | 2021 eligibility only | G.S.R. 879(E) 14-12-2022: service certificate, residence-or-work State, transfer rules, conversion of regular marks (Form 27A) | added; "a BH mark no longer implies a vehicle first registered after September 2021" | S16 |
| F-24 | `common.plate_sizes` | sizes since 2001 implied from the 2014 wording | G.S.R. 221(E) 2001 text: 200x100 / 340x200 or 500x120 / 340x200; the 1989 and 1993 rules prescribe no size | dated | S2, S4, S7 |
| F-25 | `instrument.hsrp` source | the MoRTH file named "G.S.R. 1162(E)" | it contains S.O. 6052(E) only | G.S.R. 1162(E) marked not read | S17 |
| F-26 | (new) `in-mva1939-1940` | pre-1989 not modelled | en.wikipedia (no primary) | ended, `recall-only`, `secondary-wikipedia`, prefix table inline; only the 1989 end date is primary | S28 |
| F-27 | (new) `_decode/in-diplomatic-missions.yml` | "MEA list was NOT reached" | MEA does not publish it; en.wikipedia has 122 rows | added as leads, every row `secondary-wikipedia`, `verify: true` | S28 |
| F-28 | (new) `_decode/in-rto-codes.yml` | "deliberately NOT tabled" | State transport departments and notifications | see §3 | per row |
| F-29 | `common.not_modelled` | — | G.S.R. 417(E) (2025) hydrogen plate is a DRAFT; Rent a Motor Cycle Scheme has no colour clause; military | recorded, no series | S26, S27 |

Verified unchanged (quotes re-read against the instruments): BH format (rule 50(8)), temporary format (rule 53C), vintage (rule 81A-81C), trade 2022 (rule 35(3), 39(2)), EV green (rule 50(2A)), CD/CC/CDP/CCP colours and 41 x 14 cm plate (rule 77), consular 2017 colour change (G.S.R. 633(E)), LA and TG 2024 notifications.

## 2. Per series

Status: **V** verified unchanged · **C** corrected · **A** added.

| Series | Status | Settling quote |
|---|---|---|
| in-standard-1989 | C (colours, end 2002, regex, 1989 sizes, composition) | S.O. 444(E) proviso (d) "in other cases, in white on a black ground" |
| in-standard-2001 | A | G.S.R. 221(E) "(B) in other cases, in Black colour on White background" |
| in-standard-hsrp-2004 | C (regex, composition, HSRP detail) | rule 50(1); "DL 5C A 0068" |
| in-transport-1989 | C (colours, end 2002, regex) | proviso (a) "in black on a white ground" |
| in-transport-2001 | A | G.S.R. 221(E) "(A) in the case of transport vehicles in Black colour on yellow background" |
| in-transport-hsrp-2004 | C (regex) | S.O. 2339(E) row 2 |
| in-rent-a-cab-1989 | A | proviso (e) "in yellow on a black ground"; S.O. 2339(E) rows 3-4 |
| in-mva1939-1940 | A (secondary) | en.wikipedia "From 1940 till 1989" |
| in-electric-green-2018 | C (regex, composition) | rule 50(2A); S.O. 2339(E) rows 5-6 |
| in-bh-2021 | C (2022 amendment) / V format | rule 50(8); G.S.R. 879(E) |
| in-temporary-2021 | C (colour) / V format | rule 53C; proviso (b); S.O. 2339(E) row 10 |
| in-dealer-1989 | C (colour) / V format | proviso (c) "in white on a red ground" |
| in-dealer-2022 | V | rule 35(3) "AB 12 A 1234 TC 0001"; rule 39(2) |
| in-vintage-2021 | V | rule 81B(1) "XX VA YY ****" |
| in-diplomatic-cd-1989 | C (2020 notes) / V | rule 76(6), 77(1)(i); S.O. 2339(E) row 7 |
| in-consular-cc-1989 | V | rule 77(1)(ii) pre-2017 |
| in-consular-cc-2017 | V | G.S.R. 633(E); S.O. 2339(E) row 8 |
| in-un-1995 | C (2020 restriction) | G.S.R. 682(E) rule 76A |
| in-nondiplomatic-cdp-1997 | V | rule 76-B(1), 77(1)(iii); S.O. 2339(E) row 9 |
| in-nondiplomatic-ccp-1997 | V | rule 76-B(2) |
| in-io-iod-2020 | A | G.S.R. 682(E) rule 76A(a) |
| in-io-ioc-2020 | A | G.S.R. 682(E) rule 76A(b); S.O. 2339(E) row 8 |

22 series (was 16). No id renamed or removed.

## 3. Decode tables

### in-state-codes.yml

36 current codes + 5 withdrawn (OR, UA, DN, TS, and TG's one-week 2014 allotment) + `not_state_codes` (PN added). Evidence: **32 original 1989 rows `instrument`** (S.O. 444(E) read in full); CG, UA, JH, LA, DD-2020, DN-removal, TG-2024 `instrument` (amending S.O. read); OD, UK, TS, TG-2014 `instrument-republished` (Casemine footnotes; S.O. 1486(E) also in a High Court judgment). Each row carries its Table entry number (1-32, 6A, 14A, 17A, 29A, 31A).

### in-rto-codes.yml (NEW) — the registering-authority table

**Authority.** S.O. 444(E) para 1 makes the number "the code number of the Registering Authority to be allotted by the State Government or as the case may be the Administrator of the Union territory", so the authority for every row is a State instrument or a State transport department's own list. The central master (MoRTH's VAHAN office master) refused TLS from our network ("LibreSSL SSL_connect: SSL_ERROR_SYSCALL", 2026-11-26) and its drop-downs are AJAX, so no archive holds them: **0 rows are `official-central`** except two Bihar rows from a CAG audit. Method: six parallel researchers (one per region, one brief), each taking the State's official list where reachable (often only via the Internet Archive), comparing it against the parsed en.wikipedia list (rev 1387078165, 2026-11-22) and at least one other secondary site, recording every disagreement. Group E (Punjab, Himachal, J&K, Ladakh, MP) was finished in a second session.

**Rows per State, official versus secondary** (`counts:` in the file):

| State | rows | official-state | official-central | secondary-wikipedia | secondary-other | official % | disagreements |
|---|---|---|---|---|---|---|---|
| AN | 2 | 0 | 0 | 0 | 2 | 0% | 1 |
| AP | 45 | 43 | 0 | 1 | 1 | 96% | 6 |
| AR | 26 | 0 | 0 | 20 | 6 | 0% | 22 |
| AS | 37 | 0 | 0 | 33 | 4 | 0% | 5 |
| BR | 43 | 0 | 2 | 38 | 3 | 5% | 6 |
| CG | 30 | 27 | 0 | 3 | 0 | 90% | 2 |
| CH | 5 | 3 | 0 | 1 | 1 | 60% | 2 |
| DD | 3 | 0 | 0 | 3 | 0 | 0% | 1 |
| DL | 45 | 42 | 0 | 3 | 0 | 93% | 21 |
| DN | 1 | 0 | 0 | 1 | 0 | 0% | 0 |
| GA | 12 | 0 | 0 | 12 | 0 | 0% | 2 |
| GJ | 40 | 38 | 0 | 2 | 0 | 95% | 9 |
| HP | 109 | 0 | 0 | 107 | 2 | 0% | 35 |
| HR | 99 | 68 | 0 | 31 | 0 | 69% | 21 |
| JH | 24 | 24 | 0 | 0 | 0 | 100% | 0 |
| JK | 23 | 23 | 0 | 0 | 0 | 100% | 4 |
| KA | 67 | 67 | 0 | 0 | 0 | 100% | 2 |
| KL | 96 | 87 | 0 | 1 | 8 | 91% | 4 |
| LA | 3 | 3 | 0 | 0 | 0 | 100% | 5 |
| LD | 9 | 0 | 0 | 9 | 0 | 0% | 2 |
| MH | 61 | 60 | 0 | 1 | 0 | 98% | 13 |
| ML | 14 | 11 | 0 | 2 | 1 | 79% | 6 |
| MN | 15 | 0 | 0 | 8 | 7 | 0% | 8 |
| MP | 63 | 0 | 0 | 57 | 6 | 0% | 9 |
| MZ | 11 | 2 | 0 | 7 | 2 | 18% | 7 |
| NL | 12 | 10 | 0 | 1 | 1 | 83% | 8 |
| OD | 35 | 35 | 0 | 0 | 0 | 100% | 0 |
| PB | 94 | 2 | 0 | 92 | 0 | 2% | 30 |
| PY | 5 | 0 | 0 | 5 | 0 | 0% | 1 |
| RJ | 60 | 0 | 0 | 60 | 0 | 0% | 6 |
| SK | 8 | 0 | 0 | 8 | 0 | 0% | 6 |
| TG | 40 | 40 | 0 | 0 | 0 | 100% | 7 |
| TN | 172 | 172 | 0 | 0 | 0 | 100% | 12 |
| TR | 8 | 8 | 0 | 0 | 0 | 100% | 10 |
| UK | 22 | 20 | 0 | 1 | 1 | 91% | 22 |
| UP | 94 | 77 | 0 | 5 | 12 | 82% | 26 |
| WB | 99 | 12 | 0 | 87 | 0 | 12% | 7 |
| **all** | **1532** | **874** | **2** | **599** | **57** | **57%** | **328** |

**Best authority per State** is the `states:` block of the file (URL and note per State). Official lists reached: AP (G.O.Ms.No.54 of 2018 + the 1989 First Schedule to APMVR rule 80), CG, DL (zonal-office PDF + the Department's class-letter FAQ + running-series page of 23-07-2026), GJ (2021 capture), HR (directory + 2017 gazette), JH, JK (2022 capture), KA, KL, LA (UT orders 2019 and 2025), MH (July 2026 list, MH-01..60), ML, NL, OD, TG (G.O.Ms.No.11 of 14-03-2024), TN (STA table 2023-08-04), TR, UK, UP (2018 table); partial for CH, MZ, PB (PB-92, PB-99), WB (12 codes, from a private mirror of two notifications). Secondary only: AN, AR, AS, BR, DD/DN, GA, HP, LD, MN, MP, PY, RJ, SK.

**Disagreements worth a reader's attention** (all 328 are in the file's `disagreements:`):

- Telangana: one official code per office from 2024 (TG-01..38); Hyderabad's TG-09..14 are assigned jointly, the per-zone split is Wikipedia's.
- Andhra Pradesh: since January 2019 one State-wide number (AP-39, "39 and subsequent numbers", G.O.Ms.No.54); AP-01..38 decode only old plates; AP-40 has no G.O. in hand.
- Delhi: DL-14 is issued by zonal office 13, not a separate office; Wikipedia's meanings of A, Q and W disagree with the Department's FAQ; B, D, F rest on Wikipedia only; since 2023 some offices issue two-wheelers under A, P, T series.
- Nagaland: official NL-10 / NL-11 for government vehicles vs Wikipedia's NL-09 / NL-10.
- Gujarat: GJ-28, GJ-29 named officially, "Not Allocated" per Wikipedia.
- Karnataka: KA-05 Jayanagar (official) vs Jayaprakash Nagara (Wikipedia).
- Tamil Nadu: Wikipedia drops letters from sub-office series (TN-15M vs official TN-15-MA), gives TN-57W to two places, lists a TN-84U the official table lacks.
- Uttarakhand: UK-03 Tanakpur and UK-11 Karanprayag (official) vs Champawat and Gopeshwar (Wikipedia).
- Mizoram: MZ-09 merged into MZ-01 in 2020 (official) then reported re-drawn for Saitual in 2025.
- Lakshadweep LD-07 (Kalpeni vs Chetlat), Rajasthan RJ-59 (Shahpura vs "Jaipur second"), Manipur and Arunachal (carinfo's shifted numbering) remain unresolved.

**Special series found** (rows of `kind: series`): Delhi class letters C, S, P, V, G, M, A, E, L, Y, Z, N, T, RT, RX/RY, MC, K, Q, W, R, NCR, ER, EC, TEMP, GD, EV; TN-(any)-G (State Government) and TN-(any)-N (State Transport Undertakings); AP and TG Z (State road transport corporation), P (police), T-Y (transport); KL-15 (KSRTC), KL-90 (government) with letters A-G; KA-57 (STU and autorickshaws); WB letter ranges splitting one number between two offices (WB-17 A-M Srirampur / N-Z Arambagh, also WB-18, WB-31/32, WB-49/50); LA-02B.

### in-diplomatic-missions.yml (NEW)

122 MEA mission numbers from en.wikipedia, every row `secondary-wikipedia` and `verify: true`; the MEA does not publish the list and no second source was found.

## 4. Render facts now in the data

| Fact | Value | Source | In the data |
|---|---|---|---|
| Plate sizes | 340x200, 500x120 (LMV single line), 200x100 (two/three-wheelers, quadricycles, e-rickshaw/e-cart), 285x45 (tractor/power-tiller front, optional motorcycle front); diplomatic 410x140 | rule 50(1)(vi) + provisos; rule 77(1) | yes (`design.plate`, `plate_variants`) |
| Character minima (current) | cars etc. 65/10/10 mm (height/stroke/space); m/c rear letters 35/7/5, numerals 40/7/5; m/c front 30/5/5 (<70 cc 15/2.5/2.5); 3-wheelers 35/7/5 or 40/7/5 | rule 51 (1993) | yes (`design.characters`, `common.characters`) |
| Character minima (1989-1993) | letters 65 high 15 stroke, numerals 90 high 20 stroke, spacing 15 | rule 50(a) as made | yes (`in-standard-1989`, `in-transport-1989`) |
| Diplomatic characters | letters 60/20, numerals 90/20, spacing 10; m/c two-thirds | rule 77(2) | yes |
| Layout | two lines (State + office / rest); front may be one line; 200x100 split rule | rule 50(3) | yes |
| Typeface | **none prescribed**; each type-approval holder submits its own glyph drawings | AIS-159 Annex A 2.13 | yes (`common.characters.typeface`) — a render must use a generic condensed sans and say so |
| IND legend | blue, extreme left centre, 1/4 letter height | rule 50(1)(ii) | yes |
| Hologram | 20x20 ±1 mm, top left, chakra ≥15 mm, blue | Order 6(v); AIS-159 6.3 | yes |
| PIN | ≥10 digits, 5.00±0.2 mm, bottom left, two vendor letters | Order 6(vi); AIS-159 6.6-6.7 | yes |
| Material | aluminium 1.0 -0/+0.2 mm, corners ~R10, embossed border and characters | rule 50(1)(i); AIS-159 6.1 | yes |
| Colours | names for every class (S.O. 2339(E) table); CIE x,y polygons for white, yellow, green sheeting (day and night) | AIS-159 Tables 3-4 | polygons in `common.colours.numbered_colours`; hexes remain `observed` |
| Third-plate sticker | 100x60, colours by fuel, BS-VI green strip | Order 6(viii)-(ix); S.O. 1759(E) | yes |
| Not in any source read | exact character positions, character widths, glyph shapes; red, black, deep-blue and light-green coordinates | — | recorded as gaps |

## 5. Folklore from the first wave, resolved

| First-wave claim | Now |
|---|---|
| ordinary series avoids I and O — "folklore" | **TRUE and primary**: S.O. 444(E) para 2 |
| blank first series — Wikipedia only | **TRUE and primary**: S.O. 444(E) para 2 |
| red-on-yellow temporary plate — "folklore" | **TRUE and primary**: S.O. 444(E) proviso (b); S.O. 2339(E) row 10 |
| OR → OD "commonly dated to 2012" | S.O. 1401(E), 21-6-2012 (republished) |
| TS "corroboration-only" | S.O. 1486(E) 9-6-2014 (republished; High Court judgment) |
| Delhi "C" class letter — unsourced | Delhi Transport Department FAQ and running-series pages (official-state, rows in `in-rto-codes`) and the HSRP Order's "DL 5C A 0068" |
| "the Indian plate font is fixed by the HSRP type-approval chain" | false: AIS-159 prescribes no glyphs |


## 6. Open questions, ranked by what a reader of the public page would notice

1. **VAHAN office master** — from an Indian network it would upgrade the 656 secondary RTO rows (Rajasthan, Madhya Pradesh, Himachal, Punjab, West Bengal, Bihar and the North-East are the big ones) in one pass, and date every office.
2. **Delhi class letters B, D, F** and the 2026 zonal realignment order (not fetchable): the most-searched office family on the page.
3. **Typeface**: none is prescribed, so a 1:1 render cannot exist in law; a render must say "generic condensed sans" until a type-approval drawing (AIS-159 Annex A 2.13) is obtained.
4. **Colours outside AIS-159**: red (trade, temporary characters), deep blue and light green (diplomatic families), black (rent-a-cab background) have names only.
5. **S.O. 2339(E) row 9** prints "CD"/"UN"/"IOD" against white-on-light-green: a slip or a rule? It decides the IOD plate's colour.
6. **S.O. 606(E) (2007), S.O. 1401(E) (2012), S.O. 1324(E) and S.O. 1486(E) (2014)** read only through a republisher; their gazette copies (e-Gazette numbers not found) would make those rows `instrument`.
7. **AP-40**: no G.O. in hand; the page should say "AP-39 since 2019" with confidence and AP-40 with caution.
8. **Military plates**: no MoD instrument; the page can describe the format only as secondary.
9. **Pre-1989 (MVA 1939) marks**: the allotment instruments; today secondary only.
10. **G.S.R. 1162(E) (2018)** and **S.O. 1018(E) (2019)**: the HSRP companion rule and the Order amendment behind AIS-159's different test-agency letters.
11. **Hydrogen plate** (G.S.R. 417(E), draft 2025): watch for the final notification.
12. **Pondicherry/Puducherry** in the Table, and the Punjab "PN" misprint: whether any corrigendum exists.

## Skipped against the task

- The e-Gazette search interface (ASP.NET form) was not driven; individual 2020-2021 notifications were taken by their direct e-Gazette URLs where known.
- The Hindi text of every notification other than S.O. 444(E) was not compared.
- State notifications behind each RTO number were sought only where the State publishes them; most States publish lists, not notifications.
- The 1939-era allotments, princely-state and colonial formats are not modelled beyond `in-mva1939-1940`.

## Findings in one paragraph

The State-code notification the first wave could not reach, S.O. 444(E) of 12 June 1989, is on the Internet Archive and was read in full together with its amendment chain. It moves the ordinary mark's composition from "reconstructed" to instrument (a blank first series, up to four figures, no I or O), and it shows the 1989 colours were the reverse of the file's (private white on black, transport black on white) until rule 50(2)(d) changed them in 2001-2002. A 2020 colour table (S.O. 2339(E)) the first wave had not seen confirms the rent-a-cab black plate, the red-on-yellow temporary plate and the white-on-red dealer plate as law. Six series were added (two 2001 plain plates, rent-a-cab, the 1939-format history, IOD and IOC), the HSRP chain was completed with the 2018 Order's drawing and AIS-159 (tolerances, chromaticity, no typeface), and two decode tables were added: 1,532 registering-authority rows across 36 States and UTs (876 official, 656 secondary, 328 disagreements recorded) and the diplomatic mission numbers (secondary). No id was renamed or removed.

## NEW BRANCHES

- The Internet Archive's Gazette of India collection (in.gazette.e.YYYY.N, ~2,000 items a year to 2012) holds the 1989-2012 MoRTH notifications as OCR'd scans: the same route serves the rest of the CMVR history (rule 47-48, 76-80) and other ministries' plate-adjacent instruments.
- State transport departments' own lists, captured by the Internet Archive, are the practical authority for 60% of RTO codes; a quarterly refresh of those captures keeps the table current.
- Per-RTO pages: 876 rows have an official source URL and excerpt to cite on the page.

## Source index

Every row of `in-rto-codes.yml` carries its own source URL and verbatim excerpt; the per-State research logs (every URL tried, failures with exact messages) are kept with the research archive, not in this repo.

| # | Instrument / page | Exact URL | Read how | What it proves |
|---|---|---|---|---|
| S1 | S.O. 444(E), 12-6-1989 (Gazette Extra. No. 339, pp. 33-35) | https://archive.org/download/in.gazette.e.1989.1182/E-0622-1989-0339-27189.pdf | IN FULL, page images raw/ia1989/so444p-34.png, -35.png (Hindi + English) | 32-row Table (Punjab printed PN in English, PB in Hindi), para 1 composition, para 2 series letters excl. I/O, colour proviso (a)-(e), in force 1-7-1989 |
| S2 | CMVR 1989 as made, G.S.R. 590(E) 2-6-1989 | https://archive.org/download/in.gazette.e.1989.472/E-0618-1989-0287-26479.pdf p. 119 | rules 50-51 from page image raw/ia1989/cmvr1989-119-right.png | 1989 character sizes (letters 6.5/1.5 cm, numerals 9/2 cm, spacing 1.5 cm; m/c 4.5/1, 6/1, 1 cm), no colours, no plate size |
| S3 | S.O. 827(E), 11-11-1992 | https://archive.org/details/in.gazette.e.1992.1642 | OCR text raw/ia1992/ | substituted proviso: Eighth-Schedule additional plate; colours unchanged |
| S4 | G.S.R. 338(E), 26-3-1993 | https://archive.org/details/in.gazette.e.1993.566 | OCR (lines 6700-6860) | rule 50(2)-(6) incl. two-line layout; rule 51 table |
| S5 | S.O. 1080(E), 30-11-2000 | https://archive.org/details/in.gazette.e.2000.712 | OCR | 6A Chhattisgarh CG; 31A Uttaranchal UA |
| S6 | S.O. 14(E), 5-1-2001 | https://archive.org/details/in.gazette.e.2001.1766 | OCR | 14A Jharkhand JH |
| S7 | G.S.R. 221(E), 28-3-2001 | https://archive.org/details/in.gazette.e.2001.1770 | OCR (lines 1293-1690) | rule 50(1) security plate; sizes; cl. (d) black-on-yellow / black-on-white, embossed + hot-stamped |
| S8 | G.S.R. 901(E), 13-12-2001 | https://archive.org/details/in.gazette.e.2001.1779 | OCR | cl. (d) re-substituted; compliance 1-2-2002 / 1-7-2002; recital |
| S9 | Casemine consolidation of S.O. 444(E) | https://www.casemine.com/act/in/5f5f11eb9fca195c05cce88e | page text (../casemine-SO444.txt) | amendment footnotes: 606(E) 2007, 1401(E) 2012, 1324(E)/1486(E) 2014, 295(E), 4262(E) |
| S10 | HC Hyderabad PIL (Telangana Yuva Shakti), 2014 | https://www.courtkutchehry.com/judgements/728279/pdf (HTML) | text | 9-6-2014 notification substituting TS for TG at 29A |
| S11 | S.O. 4262(E), 25-11-2019 | https://web.archive.org/web/20250322015420/https://morth.nic.in/sites/default/files/notifications_document/S.O.%204262(E)%20dated%2025%20th%20November%20Registration%20Mark%20for%20Ladakh%20LA.pdf | in full | 17A Ladakh LA |
| S12 | S.O. 295(E), 22-1-2020 | https://web.archive.org/web/20251009192919/https://morth.nic.in/sites/default/files/notifications_document/SO%20295.pdf | in full | 7 CG, 8 DNH&DD DD; in force 26-1-2020 |
| S13 | S.O. 2339(E), 14-7-2020 | https://egazette.gov.in/WriteReadData/2020/220525.pdf ; https://cgtransport.gov.in/GadgetPDF_File/14072020_mark-compressed14-07-2020.pdf | in full | colour proviso + para 2A 11-row table |
| S14 | S.O. 1306(E), 12-3-2024 | https://web.archive.org/web/20250629203100/https://morth.nic.in/sites/default/files/notifications_document/8-SO%201306(E)%2012%20March%202024%20TG%20registration%20mark%20Telangana.pdf | in full | 29A Telangana TG |
| S15 | G.S.R. 682(E), 29-10-2020 | https://web.archive.org/web/20250319133140/https://morth.nic.in/sites/default/files/notifications_document/GSR%20682(E)%2029%20october%202020%20amendment%20in%20rule%2076%20and%2076A.pdf | in full | UN/IOD/IOC; rule 76(8) legend omitted |
| S16 | G.S.R. 879(E), 14-12-2022 | https://web.archive.org/web/20231215195132/https://morth.gov.in/sites/default/files/notifications_document/MVL-23rd-GSR879(E)-dated-14%20Dec%202022-BH%20series.pdf | in full | BH: service certificate, place of application, transfer, conversion (Form 27A) |
| S17 | S.O. 6052(E), HSRP Order 2018 | https://web.archive.org/web/20220119214029/https://morth.nic.in/sites/default/files/notifications_document/Notification_no_G_S_R_1162E_dated_04_12_2018_regarding_High_Security_Registration_Plate_0.pdf | in full incl. Annexure image raw/hsrp/p-7.png | paras 1-6; sticker; "DL 5C A 0068"; Arial Bold INDIA film |
| S18 | S.O. 1759(E), 5-6-2020 | https://web.archive.org/web/20230628143650/https://morth.nic.in/sites/default/files/notifications_document/SO%201759(E)-dated-5th-June-amendment-in-Green-Strip-for-BS-VI-HSRP-order-2018.pdf | in full | BS-VI 1 cm green strip, from 1-10-2020 |
| S19 | AIS-159 (ARAI) | https://web.archive.org/web/20220420052225/https://hmr.araiindia.com/api/AISFiles/AIS_159_F_e60d8197-a77a-401a-8597-3558d3b48ab4.pdf | in full (19 pp.) | specs, chromaticity Tables 3-5, test-agency letters, no typeface |
| S20 | MoRTH CMVR chapter 3 | https://web.archive.org/web/20230522001526/https://morth.nic.in/sites/default/files/CMVR-chapter3.pdf (byte-identical to the 2021 capture) | in full (rules 47-54) | current rules 50, 51 with footnotes (stale: no 50(2A), 50(8)) |
| S21 | G.S.R. 594(E) BH | https://egazette.gov.in/WriteReadData/2021/229283.pdf | re-read | rule 50(8) table |
| S22 | G.S.R. 240(E) temporary | https://web.archive.org/web/20250707202032/https://morth.nic.in/sites/default/files/notifications_document/GSR%20240(E)%20dated%2031st%20March%202021%20Committee%20A%20Licensing%20of%20drivers%2C%20Fitness%20and%20Registration%20of%20motor%20vehicles%20%20.pdf | re-read rule 53C | |
| S23 | G.S.R. 492(E) vintage | https://egazette.gov.in/WriteReadData/2021/228336.pdf | re-read rule 81B | |
| S24 | G.S.R. 703(E) trade | https://web.archive.org/web/20250321195307/https://morth.nic.in/sites/default/files/notifications_document/GSR%20703(E)%20dt%2014%20September%202022%20for%20Trade%20Certificate.pdf | re-read rules 35, 37, 39 | |
| S25 | G.S.R. 749(E), G.S.R. 633(E) | Wayback captures 20221117151511 and 20240719005842 of the MoRTH files | re-read | |
| S26 | G.S.R. 417(E) draft, 25-6-2025 (hydrogen) | https://web.archive.org/web/20250714175743/https://morth.gov.in/sites/default/files/notifications_document/3-G.S.R.%20417(E)%20dated%20the%2025th%20June%2C%202025_0.pdf | in full incl. drawing raw/h2draft-3.png | DRAFT only |
| S27 | Rent a Motor Cycle Scheme 1997 | https://www.aptransport.org/html/pdf/the_rent_a_motor_cycle_scheme_1997.pdf | in full | no colour clause |
| S28 | en.wikipedia List of RTO districts, rev 1387078165 (2026-11-22) | https://en.wikipedia.org/w/index.php?oldid=1387078165 (API parse) | parsed to wiki-rto-list-rev1387078165.tsv | RTO baseline, secondary-wikipedia |

## Failures (exact)
- vahan.parivahan.gov.in (dashboard and vahanservice): "LibreSSL SSL_connect: SSL_ERROR_SYSCALL" during TLS handshake (2026-11-26) — the office master was not reachable; checkpost.parivahan.gov.in same.
- morth.gov.in / morth.nic.in: every /sites/default/files/... path returns the SPA shell (HTTP 200, text/html, 40,934 bytes); the Motor-Vehicle-Legislation listing renders empty in a browser. All MoRTH documents taken from Wayback captures filtered to application/pdf.
- mvd.kerala.gov.in, transport.karnataka.gov.in: curl timeout 25 s (first probe).
- www.data.gov.in: HTTP 503; api.data.gov.in: connection failure.
- hmr.araiindia.com draft Amd 1 to AIS-159: HTTP 404; no Wayback PDF capture.
- indiankanoon.org/doc/24757333/: HTTP 403 to curl.
- Internet Archive gazette collection has no 2014 or 2020 items (advancedsearch returned 0): S.O. 606(E) 2007 and 1401(E) 2012 not located among the dated items searched; 1324(E)/1486(E) 2014 not located.
- G.S.R. 1162(E) (4-12-2018) and S.O. 1018(E) (25-2-2019): not located.
- The G.S.R. 640(E) 2022 MoRTH PDF: no Wayback application/pdf capture today (the first wave's capture 20230429221406 is cited).
