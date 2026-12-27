# Command-line demo for ARA 5336 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5336"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5336.summary(lang)
puts Ara5336.privacy_note(lang)
puts
puts "== Ideas =="
Ara5336::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5336.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5336.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5336.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5336::Task.new("venue", true), Ara5336::Task.new("cake")]
guests = [Ara5336::Guest.new("Ana", 1, true), Ara5336::Guest.new("Bob", 1)]
moments = [Ara5336::Moment.new("19:00", "arrival"), Ara5336::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5336.tasks_done(tasks)}/#{tasks.size} (#{Ara5336.progress(Ara5336.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5336.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5336.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5336.budget_share(195.5, guests.size)}"
puts Ara5336.retrospective(moments, lang)
puts Ara5336.welcome("Allyson", lang)
