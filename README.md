# Etoji

[![test](https://github.com/MITSUBOSHI/etoji/actions/workflows/test.yml/badge.svg)](https://github.com/MITSUBOSHI/etoji/actions/workflows/test.yml)[![typecheck](https://github.com/MITSUBOSHI/etoji/actions/workflows/typecheck.yml/badge.svg)](https://github.com/MITSUBOSHI/etoji/actions/workflows/typecheck.yml)


Simple 干支(eto) library

Requires Ruby 3.3 or later. CI covers Ruby 3.3, 3.4, 4.0, and 4.1.

## Usage

```ruby
require 'etoji'
Etoji.geto(year: 2023)

# => #<data Etoji::Jyunishi::Animal
#  number=4,
#  emoji="🐰",
#  character="卯",
#  character_hiragana_kun="う",
#  character_hiragana_on="ぼう",
#  animal_name_ja="兎",
#  animal_name_ja_hiragana="うさぎ",
#  animal_name_en="rabbit">
```

```ruby
require 'etoji'
Etoji.geto_full_string(year: 2023)
# => "癸卯"
```

### Full details and neighboring years

```ruby
details = Etoji.geto_details(year: 2024)
details.year      # => 2024
details.character # => "甲辰"
details.reading   # => "きのえたつ"
details.emoji     # => "🐲"
details.jikkan    # => Etoji::Jikkan::Kan (甲)
details.jyunishi  # => Etoji::Jyunishi::Animal (辰)

Etoji.geto_details(year: 2024, with_prev: true, with_next: true).map do |entry|
  [entry.year, entry.character, entry.emoji]
end
# => [[2023, "癸卯", "🐰"], [2024, "甲辰", "🐲"], [2025, "乙巳", "🐍"]]
```

Without neighbors, `geto_details` returns an `Etoji::Details` value. With either
neighbor option enabled, it returns an array in chronological order, including
the requested year. `reading` joins the traditional Japanese kun readings of
the two signs. The existing `geto` and `geto_full_string` APIs are unchanged.

### Find years by sign

```ruby
Etoji.find_years(eto: "辰", from: 2000, to: 2036)
# => [2000, 2012, 2024, 2036]

Etoji.find_years(eto: "甲辰", from: 1900, to: 2100)
# => [1904, 1964, 2024, 2084]
```

`eto` accepts an exact twelve-sign character or a valid sexagenary pair.
The search includes both endpoints and returns years in ascending order, or
an empty array when there are no matches. Unknown signs and impossible pairs
(such as `"甲丑"`) raise `Etoji::Error`.

Both APIs accept years as integers or integer strings within 1–3000. Invalid
years, reversed search bounds, and requested neighbors outside this range raise
`Etoji::Error`. Calculations use the supplied calendar year; they do not adjust
for Lunar New Year or the beginning of spring.

## Development

Use Ruby 4.1.0 and Bundler 4.1.4 for development. Ruby 3.3 remains the minimum
supported runtime.

```sh
gem install bundler -v 4.1.4
bundle _4.1.4_ update --all
bundle _4.1.4_ exec rake
bundle _4.1.4_ exec steep check
```

Development dependencies start at Rake 13.4.2, RSpec 3.13.2, RBS 4.4.1, and
Steep 2.2.1, allowing patch updates. The runtime dependency is JSON 3.3.2 or
later within 3.x. `Gemfile.lock` remains local; CI resolves the declared
constraints on each supported Ruby version.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
