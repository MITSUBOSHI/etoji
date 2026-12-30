# frozen_string_literal: true

RSpec.describe Etoji do
  describe '.geto_details' do
    it 'returns the year, both signs, spelling, reading, and emoji' do
      result = Etoji.geto_details(year: '2024')
      expect(result).to be_a(Etoji::Details)
      expect(result.year).to eq 2024
      expect(result.jikkan.character).to eq '甲'
      expect(result.jyunishi.character).to eq '辰'
      expect(result.character).to eq '甲辰'
      expect(result.reading).to eq 'きのえたつ'
      expect(result.emoji).to eq '🐲'
    end

    it 'joins the traditional kun readings' do
      expect(Etoji.geto_details(year: 2023).reading).to eq 'みずのとう'
      expect(Etoji.geto_details(year: 2026).reading).to eq 'ひのえうま'
      expect(Etoji.geto_details(year: 2030).reading).to eq 'かのえいぬ'
    end

    [
      [{ with_prev: true }, [2023, 2024]],
      [{ with_next: true }, [2024, 2025]],
      [{ with_prev: true, with_next: true }, [2023, 2024, 2025]]
    ].each do |options, years|
      it "returns chronological year-bearing entries for #{options}" do
        results = Etoji.geto_details(year: 2024, **options)
        expect(results.map(&:year)).to eq years
        expect(results.map(&:character)).to eq years.map { |year| Etoji.geto_full_string(year: year) }
      end
    end

    it 'supports both year boundaries without neighbors' do
      expect(Etoji.geto_details(year: 1).year).to eq 1
      expect(Etoji.geto_details(year: 3000).year).to eq 3000
    end

    [0, 3001, 'invalid', nil].each do |year|
      it "rejects invalid year #{year.inspect}" do
        expect { Etoji.geto_details(year: year) }.to raise_error(Etoji::Error)
      end
    end

    it 'rejects neighbors outside the supported range' do
      expect { Etoji.geto_details(year: 1, with_prev: true) }.to raise_error(Etoji::Error)
      expect { Etoji.geto_details(year: 3000, with_next: true) }.to raise_error(Etoji::Error)
    end

    it 'agrees with existing APIs for every supported year' do
      (1..3000).each do |year|
        result = Etoji.geto_details(year: year)
        expect(result.character).to eq Etoji.geto_full_string(year: year)
        expect(result.jyunishi).to eq Etoji.geto(year: year)
      end
    end
  end

  describe '.find_years' do
    it 'finds every dragon year including both endpoints' do
      expect(Etoji.find_years(eto: '辰', from: 2000, to: 2036)).to eq [2000, 2012, 2024, 2036]
    end

    it 'finds a sexagenary sign at sixty-year intervals' do
      expect(Etoji.find_years(eto: '甲辰', from: '1900', to: '2100')).to eq [1904, 1964, 2024, 2084]
    end

    it 'returns an empty array when a valid sign has no match' do
      expect(Etoji.find_years(eto: '甲辰', from: 2025, to: 2030)).to eq []
    end

    it 'accepts a single-year interval and both supported boundaries' do
      expect(Etoji.find_years(eto: '甲辰', from: 2024, to: 2024)).to eq [2024]
      expect(Etoji.find_years(eto: '酉', from: 1, to: 1)).to eq [1]
      expect(Etoji.find_years(eto: '申', from: 3000, to: 3000)).to eq [3000]
    end

    ['甲丑', '甲', '龍', '', nil].each do |eto|
      it "rejects unknown or impossible signs #{eto.inspect}" do
        expect { Etoji.find_years(eto: eto, from: 2000, to: 2100) }.to raise_error(Etoji::Error)
      end
    end

    [[2025, 2024], [0, 2024], [2024, 3001], ['bad', 2024]].each do |from, to|
      it "rejects invalid intervals #{from.inspect}..#{to.inspect}" do
        expect { Etoji.find_years(eto: '辰', from: from, to: to) }.to raise_error(Etoji::Error)
      end
    end

    it 'round-trips all sixty signs without duplicate matches' do
      (1984..2043).each do |year|
        expect(Etoji.find_years(eto: Etoji.geto_full_string(year: year), from: 1984, to: 2043)).to eq [year]
      end
    end
  end
end
