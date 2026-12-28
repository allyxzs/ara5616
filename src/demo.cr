# Command-line demo for ARA 5616 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5616"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5616.summary(lang)
puts Ara5616.privacy_note(lang)
puts
puts "== Ideas =="
Ara5616::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5616.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5616.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5616.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5616::Task.new("venue", true), Ara5616::Task.new("cake")]
guests = [Ara5616::Guest.new("Ana", 1, true), Ara5616::Guest.new("Bob", 1)]
moments = [Ara5616::Moment.new("19:00", "arrival"), Ara5616::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5616.tasks_done(tasks)}/#{tasks.size} (#{Ara5616.progress(Ara5616.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5616.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5616.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5616.budget_share(195.5, guests.size)}"
puts Ara5616.retrospective(moments, lang)
puts Ara5616.welcome("Allyson", lang)
