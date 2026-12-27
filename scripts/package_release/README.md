# VehiclesDB {{VERSION}} — relational package (Parquet)

The open VehiclesDB catalog (CC BY 4.0), normalised into one table per entity.
The release dates from {{BUILT_AT}}. Running `scripts/package_release.sh`
on its `catalog/` tree writes these tables as Parquet files and as
`vehiclesdb-{{VERSION}}.sqlite`. The standard downloads `catalog.sqlite`
and `vehicles.parquet` have their own schemas. See `schema.sql` here for
the column definitions in this optional package.

| table | one row per |
|---|---|
| `meta` | release fact (version, built_at, licence, attribution text; `attribution_notices` = ATTRIBUTION.md verbatim) |
| `sources` | official source (licence, evidence type, count window) |
| `countries` | country in this release |
| `makes` | (kind, make) with founding country and evidence tier when known |
| `make_aliases`, `make_countries` | make × alias, make × registration market |
| `make_former_slugs`, `make_disputed_countries` | make × former slug, make × candidate founding country |
| `models` | (kind, model) with popularity deciles, registration years and lifecycle |
| `model_body_types` | model × body type (`position` 0 = primary) |
| `model_regions` | model × region |
| `availability` | model × country × source (the evidence) |
| `popularity` | model × country (rank, decile, confidence) |
| `model_sources`, `model_aliases` | model × source, model × alias |
| `former_ids` | retired id → its live successor |
| `xrefs` | model × scheme × value (e.g. `tan`, EU type approval) |

Join each model's rows on `(kind, model_id)` and each make's rows on
`(kind, make_id)`. The same id can appear in more than one kind.

`makes.country` names the marque's founding country. `country_tier` identifies
the evidence for it. If the origin is disputed, see `make_disputed_countries`.
`make_countries` lists the markets where the release records the make.

`registration_year_first` and `registration_year_last` are observed years of
first registration. Use `year_start` and `year_end` for actual production.
A model can have a last registration and an unknown production end. For
plans, read `lifecycle_status`, the planned years and their evidence bases.
`announced` and `unveiled` keep the source date's precision. Optional values
stay `NULL` when the catalog does not supply them.

```sql
-- DuckDB: car models on the Ukrainian register, by popularity there
SELECT mk.name AS make, m.name AS model, p.rank
FROM 'models.parquet' m
JOIN 'makes.parquet' mk ON mk.kind = m.kind AND mk.id = m.make_id
JOIN 'popularity.parquet' p ON p.kind = m.kind AND p.model_id = m.id AND p.country = 'ua'
WHERE m.kind = 'car' ORDER BY p.rank LIMIT 20;
```

```python
import pandas as pd
models = pd.read_parquet("models.parquet")
```

**Attribution is required** (CC BY 4.0 §3(a)): "Vehicle data by VehiclesDB" with a link to
https://vehiclesdb.com. The upstream register notices in ATTRIBUTION.md (in this directory) apply to every use.
See `meta` (`attribution_text`, `attribution_note`, `attribution_notices`) and https://github.com/vehiclesdb/vehiclesdb.
