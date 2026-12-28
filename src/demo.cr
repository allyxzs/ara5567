# Command-line demo for ARA 5567 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5567"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5567.summary(lang)
puts Ara5567.privacy_note(lang)
puts
puts "== Ideas =="
Ara5567::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5567.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5567.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5567.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5567::Task.new("venue", true), Ara5567::Task.new("cake")]
guests = [Ara5567::Guest.new("Ana", 1, true), Ara5567::Guest.new("Bob", 1)]
moments = [Ara5567::Moment.new("19:00", "arrival"), Ara5567::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5567.tasks_done(tasks)}/#{tasks.size} (#{Ara5567.progress(Ara5567.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5567.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5567.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5567.budget_share(195.5, guests.size)}"
puts Ara5567.retrospective(moments, lang)
puts Ara5567.welcome("Allyson", lang)
