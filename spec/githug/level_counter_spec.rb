require 'spec_helper'
require 'githug/level_counter'
require 'tmpdir'
require 'fileutils'

describe Githug::LevelCounter do
  it "counts the level files directly in a directory" do
    Dir.mktmpdir do |dir|
      FileUtils.touch(File.join(dir, "init.rb"))
      FileUtils.touch(File.join(dir, "add.rb"))
      FileUtils.touch(File.join(dir, "README"))
      Dir.mkdir(File.join(dir, "nested"))
      FileUtils.touch(File.join(dir, "nested", "commit.rb"))

      Githug::LevelCounter.count(dir).should == 2
    end
  end

  it "returns zero for a directory without ruby files" do
    Dir.mktmpdir do |dir|
      Githug::LevelCounter.count(dir).should == 0
    end
  end
end
