# Command-line demo for ARA 5221 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5221"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5221.summary(lang)
puts Ara5221.privacy_note(lang)
puts
puts "== Ideas =="
Ara5221::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5221.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5221.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5221.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5221::Task.new("venue", true), Ara5221::Task.new("cake")]
guests = [Ara5221::Guest.new("Ana", 1, true), Ara5221::Guest.new("Bob", 1)]
moments = [Ara5221::Moment.new("19:00", "arrival"), Ara5221::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5221.tasks_done(tasks)}/#{tasks.size} (#{Ara5221.progress(Ara5221.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5221.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5221.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5221.budget_share(195.5, guests.size)}"
puts Ara5221.retrospective(moments, lang)
puts Ara5221.welcome("Allyson", lang)
