require 'spec_helper'
require 'githug/hint_formatter'

describe Githug::HintFormatter do

  it "wraps text to at most the given width" do
    Githug::HintFormatter.wrap("the quick brown fox jumps", 9).should eq("the quick\nbrown fox\njumps")
  end

  it "keeps text that already fits on one line" do
    Githug::HintFormatter.wrap("short text", 40).should eq("short text")
  end

  it "returns an empty string for empty input" do
    Githug::HintFormatter.wrap("", 10).should eq("")
  end

end
