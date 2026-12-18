module Githug
  module HintFormatter

    def self.wrap(text, width)
      return text.to_s if width.nil? || width <= 0
      text.to_s.split(/\s+/).each_with_object([]) do |word, lines|
        if lines.empty? || lines.last.length + word.length + 1 > width
          lines << word.dup
        else
          lines.last << " " << word
        end
      end.join("\n")
    end

  end
end
