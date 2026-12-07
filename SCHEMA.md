# Schema

This repo is the **open VehiclesDB taxonomy** — the catalogue of *what
vehicles exist, how they're organized, how popular they are, and where they're
found*. It's designed to grow into **every kind of vehicle** and to **deepen**
(generations, variants, configs) without ever breaking what's already
published. This document is the source of truth for the shape.

Current versions: **catalog `schema_version: 3`** · **dist `schema_version: 2`**
(see `manifest.json`).

## The two things we publish

| Artifact | What | Who reads it |
|---|---|---|
| **`catalog/`** | The normalized taxonomy — the database. Per **kind** (`catalog/car/…`), split into `makes.json` + `models.json`, with availability, popularity, sources, and crosswalks. | Anyone who wants the structured data; analytics; tooling |
| **`dist/`** | Flat **projections**: `vehicles.json` (nested, the [`vehicles`](https://github.com/vehiclesdb/vehicles) gem contract), `vehicles.min.json` (array-packed), `vehicles.csv`, `vehicles.parquet`, `catalog.sqlite`. | Pickers, spreadsheets, SQL, the gem, CDN users |

`dist/` is generated from `catalog/`. Most consumers want `dist/`; the
catalogue is for when you need everything.

## The hierarchy

Everything hangs off a stable, hierarchical, path-style **id** so any layer
can be referenced and deepened independently. Adding a layer to a record is
purely additive — never a breaking change.

```
Kind            car · motorcycle · moped · van · truck · bus     (active)
                train · plane · ship · agricultural              (reserved)
└─ Make         bmw                                  id: "bmw"
   └─ Model     BMW 2 Series                         id: "bmw/2-series"
      ├─ Generation   (optional)  chassis/platform   id: "bmw/2-series/g87"
      └─ Variant      (optional)  submodel/trim      id: "bmw/2-series/m2"
         └─ Config/Spec  ← DEPTH (the paid layer), keyed by these ids:
                            engine, power, drivetrain, dimensions, per model-year …
```

Kind is a *dimension*, not a field to guess from: the same nameplate can
exist in several kinds (`volkswagen/transporter` the van, and its camper
sibling in cars) — each kind's files stand alone.

**Open vs. paid.** This repo is the **skeleton** — identity, structure,
availability evidence, popularity deciles — CC-BY 4.0 forever (see the README
Open Contract). Per-config **specs and media** are the future
[VehiclesDB API](https://vehiclesdb.com), keyed by these same ids. The
`generations`/`variants` layers are part of the *open* schema (reserved,
shapes below) and fill in over time.

## Make

`catalog/<kind>/makes.json` — array of:

| Field | Type | Notes |
|---|---|---|
| `id` | string | stable, e.g. `"bmw"` |
| `slug` | string | lowercase ASCII (NFKD-folded — `škoda` → `skoda`) |
| `name` | string | `"BMW"` |
| `aliases` | string[]? | published alternate names — nicknames, initialisms, native scripts (`["Chevy"]`, `["比亚迪"]`); absent when none curated |
| `former_slugs` | string[]? | make slugs that no longer exist because that make was merged into or renamed to this one (`["renault-trucks"]` on `renault`; added 2026.11.3). A resolver that receives a former slug answers this make. Derived from the make-merge entries of `overrides/models/former_ids.yml`; absent when none |
| `kinds` | string[] | the kinds this make is published in; in `catalog/<kind>/makes.json` always `[<kind>]` (the file's own kind) |
| `countries` | string[] | where the make's models are evidenced: the union of its models' `availability` countries (lower-case ISO 3166-1 alpha-2). **Markets, not origin** — see `country` |
| `country` | string? | the make's **country of origin**: lower-case ISO 3166-1 alpha-2 of the country where the marque was founded (`"de"` on `bmw`, `"gb"` on `mg`). Present only on a manufacturer, regulator or archive source; always with `country_tier`. See *Country of origin* below (added 2026.11.10) |
| `country_tier` | string? | what `country` rests on: `manufacturer` (the maker's or its group's own words: history page, annual report, press kit, its own museum), `regulator` (an official register or securities filing) or `archive` (a public archive, national museum or heritage trust holding the marque's records). Present exactly when `country` is |
| `country_disputed` | string[]? | a marque whose FOUNDING spans two countries (a cross-border joint venture or merger that created the name): the candidate codes, sorted, each backed by a manufacturer, regulator or archive source (`["gb", "nl"]` on `leyland-daf`). Never beside `country` |

### Country of origin

```json
{ "id": "bmw", "slug": "bmw", "name": "BMW", "kinds": ["car"], "countries": ["au", "ch", "…"],
  "country": "de", "country_tier": "manufacturer" }
```

**Definition.** The country where the **marque was founded**: the seat of the
company or division that first put vehicles on sale under that name, as the
**present-day** ISO 3166-1 alpha-2 code of that place.

- It is **not** where the vehicles are built today, **not** the
  headquarters and **not** the current owner's country: MG is `gb` (founded
  in Oxford) although a Chinese group owns it.
- A **sub-brand** launched by an existing manufacturer takes the country of
  the company that created it (Lexus `jp`, Cupra `es`).
- A **renamed or revived** marque keeps the original marque's origin when the
  revival claims continuity of the same name.
- **Former states** map to the present-day state that contains the founding
  seat: Mladá Boleslav, Austria-Hungary → `cz`; Tolyatti, USSR → `ru`;
  Kragujevac, Yugoslavia → `rs`; Zwickau, GDR → `de`. Withdrawn codes (`cs`,
  `su`, `yu`, `dd`) never appear, and the United Kingdom is `gb`.
- A marque whose **founding spans two countries** (a cross-border joint
  venture or merger that created the name) carries `country_disputed`
  (the candidates) instead of a guessed `country`. A marque founded in one
  country and continued in another is not disputed: it keeps the founding
  country (Royal Enfield, Redditch 1901 → `gb`). A headquarters or an owner
  is never a candidate.
- **Out of scope:** ownership, headquarters, plants and markets. Where a
  make is registered is `countries`, a different fact; who owns it today is
  not in the open dataset (it goes stale between releases).

**How it is sourced.** Each value rests on the manufacturer's (or its
group's) own words, on a regulator or official filing, or on a public
archive or national museum that holds the marque's records, quoted
verbatim and re-checked on the live page when it was admitted. Press
articles, reference works, enthusiast sites and Wikipedia never publish a
country of origin. The
citation itself (URL and quote) is part of the enriched layer; the open
record says which kind of source it is in `country_tier`.

**Reading it.** Absent means *not catalogued yet* (the absence rule), never
"no country". A published value is never silently removed or changed: the
build fails on it, and a correction of a wrong value is an adjudicated
entry (`overrides/models/gate_acks.yml` `origin:`) noted in the CHANGELOG. Coverage starts with the makes that carry most registrations;
the tail fills in over releases. "German car brands" is
`makes.filter(m => m.country === "de")`; to include disputed marques, also
match `country_disputed`. Make identity is kind-independent, so a make has
the same origin in every `catalog/<kind>/makes.json` and in
`dist/vehicles.json`.

## Model (nameplate)

`catalog/<kind>/models.json` — array of:

| Field | Type | Notes |
|---|---|---|
| `id` | string | `"<make>/<model>"`, e.g. `"bmw/2-series"` (kind-scoped by file) |
| `make_id` | string | `"bmw"` |
| `slug` | string | bare model slug, e.g. `"2-series"` |
| `name` | string | `"2 Series"` |
| `kind` | string | `car` · `motorcycle` · `moped` · `van` · `truck` · `bus` |
| `body_types` | string[]? | see *Body types* below — **absent = not catalogued** |
| `aliases` | string[]? | documented alternate names — native scripts, market names, nicknames (`["Rabbit"]` for the Golf); absent when none curated |
| `availability` | object[] | where the model is evidenced — see below; an entry carried from an earlier window of a rolling register carries `last_observed` |
| `regions` | string[] | continents rolled up from `availability` — `eu`,`na`,`sa`,`as`,`oc`,`af` (the cheap continent filter) |
| `popularity` | object? | measured popularity (`global_decile`, `mass_decile`, `by_country`) — see below; absent = no counts yet |
| `sources` | string[] | ids of the sources that evidence this record (see SOURCES.md) |
| `xrefs` | object? | crosswalks; today `{"tan": [...]}` EU type-approval numbers where measured |
| `registration_years` | object? | `{"first": 1998, "last": 2026}` — a HINT: the earliest and latest FIRST-REGISTRATION year seen for this record in the registers whose year series is first-registration based (fi, nl), counting only years with ≥ 2 vehicles in one register. Registration, not production: never use it as a validation bound (imports, re-registrations and register typos sit at both ends). Absent when no such series (added 2026.11.3) |
| `lifecycle` | object? | the model's lifecycle — status and years, from manufacturer/press evidence; see *Lifecycle* below. Absent = not catalogued yet (added 2026-11, lane LIFE). It replaces the never-populated reserved `year_start`/`year_end` pair, which will not be emitted |
| `generations` | object[]? | reserved layer — shape below |
| `variants` | object[]? | reserved layer — shape below |

**The absence rule (binding):** absent optional keys mean **"not catalogued
yet"** — never "no" and never a schema change. Code against presence, not
against versions.

### Body types

Vocabulary: `hatchback sedan wagon suv mpv coupe convertible roadster pickup
van trike`. A nameplate can span bodies (`volkswagen/golf` →
`["hatchback", "wagon"]` — the estate folds into the nameplate).

Body types are **kind-aware**: cars always carry them; two-wheelers only for
`trike`; vans/trucks/buses don't yet (no honest vocabulary derivable from
registers — absent, per the absence rule, until one exists).

### How a record enters the catalog

A model publishes when its register evidence corroborates it: ≥ 2 minting sources, or one source above the per-kind floor (car 1,000, van/motorcycle/moped 300, truck 150, bus 50). Publication hysteresis holds an existing id through ordinary churn.

Since 2026-11-11 the same file has a **manufacturer** form: a named production vehicle that its manufacturer has officially announced publishes with no register vehicle at all, on a tier-1 source and a dated announcement, and always with a `lifecycle` (see *Records admitted on manufacturer evidence*).

Since 2026-11 (the release after 2026.11.11) a published record also survives a **rolling register window that moves past it**. Flow registers (Spain, Argentina, Germany's year-to-date file, Ireland, Luxembourg, Malaysia, Thailand, Ukraine; `manifest.json` `sources[].count_window`) count only the registrations of a recent window, so a model registered in July drops out of a window that starts in August although its vehicles are still on the road. For **12 months** after the last window that counted it, the country stays in its `availability` marked `last_observed` (see *Availability*), and a record no flow register counts now stays published. A record the current window still counts is judged by the ordinary rules above. Nothing current is claimed for it: it has no rank or decile in that country, and a record evidenced only that way has no `popularity`. Stock registers (a fleet snapshot: NL, FI, GB, NZ, …) are not carried, because a model absent from a fleet snapshot has no vehicle left there. A removal (`removals.yml`), a former id (`former_ids.yml`) or a demotion always wins over the carry. See DECISIONS.md "Rolling register windows".

Since 2026-11-09 a curated **attested admission** (`overrides/models/attested.yml`) can also publish a real nameplate below that floor, for example a single-market brand or a rare classic. It needs at least one minting register vehicle and a tier-1/tier-2 source. Nothing in the record shape changes: an attested record carries exactly the availability and popularity its register rows give it. See DECISIONS.md.

### Lifecycle

```json
"lifecycle": { "status": "ending", "year_start": 2023, "year_end_planned": 2027, "announced": "2019-11-21" }
```

| key | type | meaning |
|---|---|---|
| `status` | string | `announced` — officially announced, production not started (including a nameplate whose return is announced) · `in_production` · `ending` — in production with a stated end · `ended` · `cancelled` — announced, then cancelled by the manufacturer |
| `year_start` | int? | first year the nameplate was actually produced |
| `year_end` | int? | last year of production. Present only when nothing is in production and every run's end is dated (an ended model whose end year is unsourced has no `year_end`) |
| `year_start_planned` | int? | the stated production start of an `announced` model |
| `year_start_planned_basis` | string? | what that start date rests on (see `*_planned_basis` below) |
| `year_end_planned` | int? | the stated end of an `ending` model. A plan, not a fact: someone said it, and it can move |
| `year_end_planned_basis` | string? | what that end date rests on: `company_filing` (a filing, shareholder letter or regulator file), `company_statement` (the manufacturer's press release, website or official account) or `executive_statement` (an executive speaking — a CEO post, interview or event remark) |
| `announced` | string? | the manufacturer's first announcement, `YYYY`, `YYYY-MM` or `YYYY-MM-DD` (for `announced`, the first announcement of the coming model) |
| `unveiled` | string? | `announced` status only: the latest public unveiling of the coming model, when it differs from the first announcement (Tesla's Next Gen Roadster: announced 2017-11-16, unveiled 2026-10-15) |

Reading it: `in_production` 2017 → "2017–now"; `ending` 2023/2027 →
"2023–2027 (planned)" — and say who planned it from
`year_end_planned_basis`; `ended` 2012/2026 → "2012–2026"; `announced` 2028 →
"Coming 2028". An `announced` record that ALSO has `year_start`/`year_end` is
a nameplate whose earlier production ended and whose new generation is
announced: Tesla Roadster `{status: announced, year_start: 2008, year_end:
2012, year_start_planned: 2028, year_start_planned_basis:
"executive_statement", unveiled: "2026-10-15", announced: "2017-11-16"}` →
"2008–2012 · new generation unveiled 15 Oct 2026, planned 2028". **Lifecycle is not registration.** `registration_years` is
when vehicles were first registered (imports and late registrations sit at
both ends); `lifecycle` is when the maker built them.

Every fact behind it is curated from evidence outside the registers — the
manufacturer's own filings and pages first, reputable press second — and a
lifecycle is published only when its years rest on such a source: a
Wikipedia-only fact never reaches this object. Who stated a planned date and
when, the citations and the notes are the enriched layer. The status is
*derived* from those facts at build time; it is never typed by hand.

### Records admitted on manufacturer evidence

A model the manufacturer has officially announced, or is already building,
can be in the catalog before any register carries it (the Tesla Cybercab and
Semi in 2026.11). Such a record has the ordinary shape with
`availability: []`, `regions: []`, `sources: []`, no `popularity`, and always
a `lifecycle`. With no counts it has no rank or decile, adds nothing to any
mass share, and sits in the `"none"` band of `decile-mass.json`.
`manifest.json` carries two counts per kind, each absent when zero:
`kinds.<kind>.unregistered` — records with no `registration` evidence in
any country, whatever their status: records admitted on manufacturer evidence
(`availability: []`) and records evidenced only by type approval or sales
(US/Canadian catalogue-only models); "models on the road" =
`models − unregistered`. `kinds.<kind>.announced` — records whose lifecycle
status is `announced`; this includes a registered nameplate whose new
generation is announced (Tesla Roadster), so never subtract it from a
registered count. Among them in 2026.11.8: the Tesla Cybercab
(car, `in_production`) and Semi (truck, `in_production`) are unregistered; the
Roadster is announced but registered. When
register rows arrive they land on the same id. Admission rule: DECISIONS.md
"Lifecycle".

### Availability

```json
"availability": [
  { "country": "nl", "evidence": "registration", "source": "nl_rdw" },
  { "country": "us", "evidence": "approval",     "source": "us_fueleconomy" }
]
```

| `evidence` | Means |
|---|---|
| `registration` | vehicles of this model are registered / on the road there |
| `approval` | type-approved / certified for sale there (catalog evidence) |
| `sales` | verified sales reporting |

`last_observed` (added 2026-11, after 2026.11.11) appears **only** on an entry that a rolling
(flow) register no longer counts in its current window but did within the last
12 months. It is that register's count window, `{"from": "YYYY-MM", "to":
"YYYY-MM"}`, in which it last counted the model:

```json
{ "country": "es", "evidence": "registration", "source": "es_dgt",
  "last_observed": { "from": "2026-07", "to": "2026-09" } }
```

Read it as "vehicles of this model were registered there during that window
and are still registered; the register's current window does not include
them". An entry without `last_observed` was counted in the source's current
window (`manifest.json` `sources[].count_window`). A `last_observed` country
has no `popularity.by_country` entry, because there is no current count to
rank. The window labels each published id last held are kept in
`catalog/<kind>/_last_evidence.json` (`schema: "last-evidence/1"`; ids,
display names, window labels and the register's raw spellings that landed on
each id; no counts), which the next build reads, so a build from a fresh
clone carries exactly what the release carried.

Availability is **evidence of presence, not marketing history**: New
Zealand's grey-imported JDM models are correctly listed as available in `nz`.

### Regions

`regions` is the continent rollup of `availability`, computed by the pipeline
so downstream apps don't keep rebuilding their own country→continent table:

| code | continent |
|---|---|
| `eu` | Europe | `na` North America | `sa` South America |
| `as` | Asia | `oc` Oceania | `af` Africa |

"European-only" filtering is then `regions == ["eu"]`; "available in Asia" is
`regions.includes("as")`. Same coverage caveat as popularity: a continent
appears only where we hold a source for it (see `manifest.json.countries`).

### Popularity

```json
"popularity": {
  "global_decile": 5,
  "mass_decile": 1,
  "by_country": {
    "nl": { "rank": 1, "decile": 1, "confidence": "measured" },
    "th": { "rank": 305, "decile": 9, "confidence": "measured" }
  }
}
```

- `rank` — position among all models of that kind in that country, from real
  registration/fleet counts. `decile` — 1 (top 10%) … 10.
- `global_decile` — the mean of the model's per-country deciles, equal
  country weight, rounded to a decile. It is a **presence average, not a
  mass ranking**: it rewards a model that places well in many countries, so
  the band "1" is not the head of the registration power law. Measured on
  v2026.09.1 (`catalog/meta/decile-mass.json`, pipeline#205): car decile 1
  = 90 records / 14.0% of catalog mass (17.2% of car mass); decile 2 =
  29.7% (36.6% of car); decile 3 = 22.3% (27.5% of car). Decile 2 outweighs
  decile 1. Its meaning is unchanged.
- `mass_decile` — per-**kind** rank-decile of the record's registration
  counts **summed across all measured countries**: 1 = top 10% of the
  kind's ranked records by that mass … 10 = the bottom 10%
  (`ceil(rank × 10 / n)`, n = ranked records in the kind; equal masses are
  ordered by id). Present exactly when `popularity` is. Use it when you mean
  "how many exist"; use `global_decile` when you mean "popular in many
  places". **Denominator caveat:** the sum mixes stock registers (the whole
  fleet: NL/FI/GB/NZ …) and flow registers (registrations, register
  operations or roadworthiness inspections over a window: DE/ES/IE/NO …) — see SOURCES.md for each
  country's basis — so a big stock-register market weighs more than a
  flow-register one of the same size; catalog-only sources (`ca`, `us`) and
  presence-only registers (e.g. `ch`) contribute 0. The counts
  themselves stay private; only the decile is published.
- `confidence` — `"measured"` = derived from official counts we hold;
  `"proxy"` (future tier) = public-attention signals calibrated on measured
  markets.

**Documented biases (read before ranking things):**

1. *Coverage bias:* "global" means "across the covered countries" (see
   `manifest.json.countries`). Europe is over-represented today; a
   Europe-dominant model scores better than a China-dominant one until more
   registers land.
2. *Equal country weight:* Luxembourg's deciles count as much as the UK's.
   This is deliberate (fleet-weighting would just re-derive "Europe"), but it
   means `global_decile` answers "is this model popular in many places?", not
   "how many exist?" — `mass_decile` answers the second question.
3. *Fleet vs. new-registration mix:* some sources count the whole fleet
   (NL/FI/NZ — vintage models rank), others only recent registrations
   (ES/DE/IE — recency-biased). Per-country semantics: SOURCES.md.
4. *Absolute counts are not open:* deciles/ranks are honest at this layer's
   accuracy; exact counts and time series are the depth layer.

**How much mass each band holds** is published, as shares only, in
`catalog/meta/decile-mass.json` (`schema: "decile-mass/1"`): `kinds` maps
kind → `global_decile` band (`"1"`…`"10"`, plus `"none"` for records without
popularity) → `{records, mass_share}`, and `kinds_by_mass_decile` has the
same shape keyed by `mass_decile`. Both share one whole-catalog denominator,
so each map sums to 1.0 on its own; within one kind, a band's share of that
kind's mass is its `mass_share` divided by the sum of that kind's
`mass_share`s. This is where
the caveat above is measurable by anyone.

## Generation / Variant (reserved open layers)

```json
{ "id": "suzuki/jimny/jb74", "slug": "jb74", "code": "JB74",
  "name": "4th generation", "year_start": 2018, "year_end": null }

{ "id": "bmw/2-series/m2", "slug": "m2", "name": "M2", "type": "performance" }
```

Generations capture platform/chassis drift (`code` = manufacturer chassis
code); variants capture submodels people *call* a model (M2, Golf GTI) —
`type`: `performance` · `trim` · `body` · `edition`, optionally scoped via
`generation`. Both layers are currently unpopulated (they return with the
depth work); the shapes are binding so consumers can code against them today.

## `dist/vehicles.json` (the gem projection)

The lean contract — **shape never breaks** (`schema_version: 2`; new keys are
optional and additive):

```json
{
  "version": "2026.07.0", "schema_version": 2, "region": "global",
  "kinds": ["bus", "car", "moped", "motorcycle", "truck", "van"],
  "makes": [
    { "name": "Volkswagen", "slug": "volkswagen", "kinds": ["car", "van"],
      "models": [
        { "name": "Golf", "slug": "golf", "kind": "car",
          "body_type": "hatchback", "global_decile": 2,
          "availability": ["ca", "es", "fi", "gb", "…"] }
      ] }
  ]
}
```

Per-model: `body_type` (primary only; absent where the catalog has none),
`global_decile` and `mass_decile` (both absent when unranked; see
*Popularity*), `country_ranks` (`{"gb": 2, "nl": 1, …}` — the model's rank
among ALL models of its kind in that country, copied verbatim from `catalog/`
`popularity.by_country[cc].rank`; absent when the model has no rank anywhere;
added 2026-10, schema v2 growth rule), `availability` (bare country codes —
the evidence detail lives in `catalog/`, including which countries are carried
with `last_observed`).

`forms` (added 2026-11, schema v2 growth rule) — curated, **make-scoped**
spellings that registries and people write for this record and that fold into
it: `"forms": ["Tucson IX35", "Tucson / IX35"]` on `hyundai/ix35`,
`["Focus C-Max", "Focus C Max"]` on `ford/c-max`, `["Nuevo Citroën C3 Aircr"]`
on `citroen/c3-aircross`. They are the keys of `overrides/models/renames.yml`,
projected onto the live record their target lands on (the slug, or the
successor named by `former_ids`), plus the entries of
`overrides/models/forms.yml`: forms an earlier release published, kept so a
pair that resolved once keeps resolving (since 2026.12.2; a form stops only
through `overrides/models/retired_forms.yml`, with a reason). A form is only meaningful **with its make**
("Marco" is the Mercedes-Benz Marco Polo, not a bare nameplate); it never
equals the record's own name or alias, never equals another record's name in
the make, and a spelling that would land on two different records of one make
is dropped. Resolvers should try `name` → `aliases` → `forms`, all
make-scoped. Absent when the record has none.

`lifecycle` (added 2026-11, schema v2 growth rule) — the same object as in `catalog/` (see *Lifecycle*); absent when not catalogued.

`registration_years` (added 2026.11.3, schema v2 growth rule) — the same hint as in `catalog/` (see *Model*): `{"first": 1998, "last": 2026}`, first-registration years, never a validation bound. Absent when unknown. Make objects carry `former_slugs` (see *Make*) when a merged make's slug now resolves to them. From 2026.11.10 they also carry the country of origin, `country` + `country_tier` or `country_disputed` (see *Country of origin*), absent when not catalogued.

Neither decile is a per-country ordering. Anything that lists "the most
popular models in country X" should sort by `country_ranks[X]` (the `vehicles`
gem's `top_models(country:)` does from 0.7.8). Countries whose sources record
presence only (us, ca for cars) have no ranks.

## `dist/vehicles.csv` / `dist/vehicles.parquet`

One row per model: `kind, make_slug, make_name, model_slug, model_name,
body_types, countries, regions, global_popularity_decile, aliases,
former_ids, mass_popularity_decile, lifecycle_status, year_start, year_end,
year_start_planned, year_end_planned` (multi-valued cells `|`-joined; empty =
absent; the five lifecycle columns appended 2026-11 — they flatten `lifecycle`). New columns are only ever **appended**, so positional readers keep
working. The parquet file is converted from the CSV and has the same columns. The CSV is one row per model and does not repeat make-level fields such as `former_slugs` or the country of origin; join on `make_slug` against `vehicles.json` or `catalog.sqlite` `makes`.

## `dist/catalog.sqlite`

Tables: `meta` (key/value), `makes (id, kind, name, former_slugs, country, country_tier, country_disputed)` (`former_slugs` `|`-joined, NULL when none; added 2026.11.3; the three origin columns appended 2026.11.10, `country_disputed` `|`-joined, NULL when absent), `models (id, kind,
make_id, slug, name, body_types, regions, global_popularity_decile,
mass_popularity_decile, lifecycle_status, year_start, year_end, year_start_planned,
year_end_planned)` (lifecycle columns appended 2026-11, NULL when absent), `availability
(model_id, kind, country, evidence, source, last_observed_from, last_observed_to)` (the two `last_observed` columns appended 2026-11, NULL when the source counts the model in its current window), `popularity (model_id, kind,
country, rank, decile, confidence)`. Ids match the JSON ids exactly.

## `manifest.json` checksums

The release `manifest.json` keeps its `dist` map (name → path) and, from 2026.11.3, carries `dist_files`: `{"dist/vehicles.json": {"sha256": "…", "bytes": 8143727, "records": 15845}, …}` for every file in `dist/` — `sha256` (hex) and `bytes` of the exact published file, and `records` (model records; CSV rows without the header) where countable. A refresher should fetch `manifest.json` first, skip when `version` is unchanged, and verify `sha256` and `bytes` before swapping a downloaded file in.

## Versioning

`version` is date-based (`YYYY.MM.PATCH`), one git **tag** per release —
the version *is* the freshness. Adding kinds, makes, models, countries, or
optional fields is a normal release. Removing or renaming a published `id`,
or changing a `schema_version`, is the only thing that counts as breaking —
it requires a major schema bump plus a migration alias, and is avoided.
