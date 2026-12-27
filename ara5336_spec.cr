require "spec"
require "../src/ara5336"

describe Ara5336 do
  it "identifies itself in three languages" do
    Ara5336.summary("en").should contain("ARA 5336")
    Ara5336.summary("pt").should contain("ARA 5336")
    Ara5336.summary("es").should contain("ARA 5336")
  end

  it "has ideas in EN, PT and ES" do
    Ara5336::IDEAS.size.should eq(4)
    Ara5336::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5336.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5336::Task.new("a", true), Ara5336::Task.new("b")]
    Ara5336.tasks_done(tasks).should eq(1)
    guests = [Ara5336::Guest.new("Ana", 1, true), Ara5336::Guest.new("Bob", 2)]
    Ara5336.confirmed_count(guests).should eq(1)
    Ara5336.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5336.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5336::Moment.new("20:00", "toast"), Ara5336::Moment.new("19:00", "arrival")]
    Ara5336.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5336.search_ideas("", "en").size.should eq(4)
    Ara5336.privacy_note("en").should contain("device")
    Ara5336.privacy_note("pt").should contain("aparelho")
    Ara5336.privacy_note("es").should contain("dispositivo")
  end
end
