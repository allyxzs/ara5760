# Command-line demo for ARA 5760 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5760"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5760.summary(lang)
puts Ara5760.privacy_note(lang)
puts
puts "== Ideas =="
Ara5760::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5760.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5760.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5760.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5760::Task.new("venue", true), Ara5760::Task.new("cake")]
guests = [Ara5760::Guest.new("Ana", 1, true), Ara5760::Guest.new("Bob", 1)]
moments = [Ara5760::Moment.new("19:00", "arrival"), Ara5760::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5760.tasks_done(tasks)}/#{tasks.size} (#{Ara5760.progress(Ara5760.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5760.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5760.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5760.budget_share(195.5, guests.size)}"
puts Ara5760.retrospective(moments, lang)
puts Ara5760.welcome("Allyson", lang)
