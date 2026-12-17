module Githug
  class LevelCounter
    def self.count(dir)
      Dir.glob(File.join(dir, "*.rb")).select { |path| File.file?(path) }.size
    end
  end
end
