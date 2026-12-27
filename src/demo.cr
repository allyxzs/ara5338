# Command-line demo for ARA 5338 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5338"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5338.summary(lang)
puts Ara5338.privacy_note(lang)
puts
puts "== Ideas =="
Ara5338::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5338.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5338.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5338.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5338::Task.new("venue", true), Ara5338::Task.new("cake")]
guests = [Ara5338::Guest.new("Ana", 1, true), Ara5338::Guest.new("Bob", 1)]
moments = [Ara5338::Moment.new("19:00", "arrival"), Ara5338::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5338.tasks_done(tasks)}/#{tasks.size} (#{Ara5338.progress(Ara5338.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5338.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5338.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5338.budget_share(195.5, guests.size)}"
puts Ara5338.retrospective(moments, lang)
puts Ara5338.welcome("Allyson", lang)
