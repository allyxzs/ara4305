# Command-line demo for ARA 4305 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4305"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4305.summary(lang)
puts Ara4305.privacy_note(lang)
puts
puts "== Ideas =="
Ara4305::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4305.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4305.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4305.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4305::Task.new("venue", true), Ara4305::Task.new("cake")]
guests = [Ara4305::Guest.new("Ana", 1, true), Ara4305::Guest.new("Bob", 1)]
moments = [Ara4305::Moment.new("19:00", "arrival"), Ara4305::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4305.tasks_done(tasks)}/#{tasks.size} (#{Ara4305.progress(Ara4305.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4305.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4305.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4305.budget_share(195.5, guests.size)}"
puts Ara4305.retrospective(moments, lang)
puts Ara4305.welcome("Allyson", lang)
