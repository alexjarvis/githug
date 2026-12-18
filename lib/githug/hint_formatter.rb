module Githug
  module HintFormatter

    def self.wrap(text, width)
      lines = []
      line = ""
      text.to_s.split(/\s+/).each do |word|
        if line.empty?
          line = word
        elsif line.length + 1 + word.length <= width
          line << " " << word
        else
          lines << line
          line = word
        end
      end
      lines << line unless line.empty?
      lines.join("\n")
    end

  end
end
