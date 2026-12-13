require "./spec_helper"

describe LuckyTask do
  it "has version in sync with shard.yml" do
    content = File.open("shard.yml") do |file|
      file.gets_to_end
    end

    version = /version\:(.*?)\n/.match(content).as(Regex::MatchData)[1].strip
    version.should eq LuckyTask::VERSION
  end

  it "caches the task list" do
    LuckyTask::Runner.tasks.same?(LuckyTask::Runner.tasks).should be_true
  end

  it "returns tasks sorted by name" do
    names = LuckyTask::Runner.tasks.map(&.task_name)
    names.should eq(names.sort)
  end
end
