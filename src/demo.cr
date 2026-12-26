# Command-line demo for ARA 4401 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4401"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4401.summary(lang)
puts Ara4401.privacy_note(lang)
puts
puts "== Ideas =="
Ara4401::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4401.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4401.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4401.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4401::Task.new("venue", true), Ara4401::Task.new("cake")]
guests = [Ara4401::Guest.new("Ana", 1, true), Ara4401::Guest.new("Bob", 1)]
moments = [Ara4401::Moment.new("19:00", "arrival"), Ara4401::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4401.tasks_done(tasks)}/#{tasks.size} (#{Ara4401.progress(Ara4401.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4401.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4401.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4401.budget_share(195.5, guests.size)}"
puts Ara4401.retrospective(moments, lang)
puts Ara4401.welcome("Allyson", lang)
