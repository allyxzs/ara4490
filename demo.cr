# Command-line demo for ARA 4490 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4490"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4490.summary(lang)
puts Ara4490.privacy_note(lang)
puts
puts "== Ideas =="
Ara4490::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4490.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4490.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4490.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4490::Task.new("venue", true), Ara4490::Task.new("cake")]
guests = [Ara4490::Guest.new("Ana", 1, true), Ara4490::Guest.new("Bob", 1)]
moments = [Ara4490::Moment.new("19:00", "arrival"), Ara4490::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4490.tasks_done(tasks)}/#{tasks.size} (#{Ara4490.progress(Ara4490.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4490.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4490.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4490.budget_share(195.5, guests.size)}"
puts Ara4490.retrospective(moments, lang)
puts Ara4490.welcome("Allyson", lang)
