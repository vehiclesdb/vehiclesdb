# frozen_string_literal: true

# Exercise the public package script without a register download or a release.
# Run ruby scripts/package_release/test.rb with the package tools installed.
require "digest"
require "fileutils"
require "json"
require "rbconfig"
require "tmpdir"

def fixture(root, current:)
  manifest = {
    version: "2099.01.1", built_at: "2026-01-02T03:04:05Z", edition: "test",
    schema_version: 3, dist_schema_version: 2, countries: ["es"],
    sources: [{ id: "fixture", name: "Synthetic register", country: "es" }],
    catalog: {}, kinds: {}
  }
  File.write(File.join(root, "ATTRIBUTION.md"), "Synthetic fixture · no register data\n")
  %w[car van].each do |kind|
    make = { id: "example", slug: "example", name: "Example", kinds: [kind], countries: ["es"] }
    model = {
      id: "example/one", make_id: "example", slug: "one", name: "One", kind: kind,
      availability: [{ country: "es", source: "fixture", evidence: "registration" }]
    }
    makes = [make]
    models = [model]
    if current
      make.merge!(country: "gb", country_tier: "manufacturer", former_slugs: ["old-example"])
      model[:availability][0][:last_observed] = { from: "2025-01", to: "2025-12" }
      model[:registration_years] = { first: 2011, last: 2026 }
      model[:lifecycle] = if kind == "car"
        { status: "ended", year_start: 2010 } # Last registration is not a production end.
      else
        { status: "ending", year_start: 2010, year_end_planned: 2028, year_end_planned_basis: "company_filing" }
      end
      makes << { id: "joint", slug: "joint", name: "Joint", kinds: [kind], country_disputed: %w[es fr] }
      models << {
        id: "joint/two", make_id: "joint", slug: "two", name: "Two", kind: kind, availability: [],
        lifecycle: { status: "announced", year_start: 1998, year_end: 2001, year_start_planned: 2030,
                     year_start_planned_basis: "executive_statement", announced: "2024", unveiled: "2026-01" }
      }
    end
    manifest[:kinds][kind] = { models: models.size, makes: makes.size }
    manifest[:catalog][kind] = {}
    FileUtils.mkdir_p(File.join(root, "catalog", kind))
    { makes: makes, models: models }.each do |name, rows|
      path = "catalog/#{kind}/#{name}.json"
      manifest[:catalog][kind][name] = path
      File.write(File.join(root, path), JSON.generate(rows))
    end
  end
  File.write(File.join(root, "manifest.json"), JSON.generate(manifest))
end

if $PROGRAM_NAME == __FILE__
  [true, false].each do |current|
    Dir.mktmpdir("package-fixture") do |dir|
      fixture(dir, current:)
      check = [RbConfig.ruby, File.join(__dir__, "check.rb"), dir]
      if current
        inside = File.join(dir, "assets")
        abort "staged inside the data tree" if system(*check, "--stage", inside, err: File::NULL) || File.exist?(inside)
        Dir.mktmpdir("package-output") do |tmp|
          dest = File.join(tmp, "staged assets")
          system(*check, "--stage", dest, exception: true)
          name = "vehiclesdb-2099.01.1"
          files = ["#{name}.sqlite", "#{name}-parquet.zip"]
          sums = "#{name}-SHA256SUMS.txt"
          abort "wrong release files" unless Dir.children(dest).sort == (files + [sums]).sort
          inventory = File.readlines(File.join(dest, sums), chomp: true)
          files.each do |file|
            digest = Digest::SHA256.file(File.join(dest, file)).hexdigest
            abort "missing digest for #{file}" unless inventory.include?("#{digest}  #{file}")
          end
        end
      else
        system(*check, exception: true)
      end
    end
  end
end
