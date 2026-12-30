# frozen_string_literal: true

module Etoji
  class Details < ::Data.define(:year, :jikkan, :jyunishi)
    def character
      jikkan.character + jyunishi.character
    end

    def reading
      jikkan.character_hiragana_kun + jyunishi.character_hiragana_kun
    end

    def emoji
      jyunishi.emoji
    end
  end
end
