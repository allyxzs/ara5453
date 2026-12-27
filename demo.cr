# Command-line demo for ARA 5453 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5453"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5453.summary(lang)
puts Ara5453.privacy_note(lang)
puts
puts "== Ideas =="
Ara5453::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5453.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5453.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5453.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5453::Task.new("venue", true), Ara5453::Task.new("cake")]
guests = [Ara5453::Guest.new("Ana", 1, true), Ara5453::Guest.new("Bob", 1)]
moments = [Ara5453::Moment.new("19:00", "arrival"), Ara5453::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5453.tasks_done(tasks)}/#{tasks.size} (#{Ara5453.progress(Ara5453.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5453.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5453.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5453.budget_share(195.5, guests.size)}"
puts Ara5453.retrospective(moments, lang)
puts Ara5453.welcome("Allyson", lang)
