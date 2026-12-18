require './lib/githug/hint_formatter.rb'
require 'spec_helper'

describe Githug::HintFormatter do

  it "should wrap text to at most the given width per line" do
    Githug::HintFormatter.wrap("the quick brown fox jumps", 10).should == "the quick\nbrown fox\njumps"
  end

  it "should leave text that already fits on one line" do
    Githug::HintFormatter.wrap("short hint", 20).should == "short hint"
  end

  it "should collapse extra whitespace" do
    Githug::HintFormatter.wrap("  a   b  ", 3).should == "a b"
  end

  it "should return an empty string for blank text" do
    Githug::HintFormatter.wrap("", 10).should == ""
  end

end
