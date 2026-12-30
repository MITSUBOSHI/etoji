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

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
