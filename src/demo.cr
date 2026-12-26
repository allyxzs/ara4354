# Command-line demo for ARA 4354 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4354"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4354.summary(lang)
puts Ara4354.privacy_note(lang)
puts
puts "== Ideas =="
Ara4354::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4354.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4354.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4354.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4354::Task.new("venue", true), Ara4354::Task.new("cake")]
guests = [Ara4354::Guest.new("Ana", 1, true), Ara4354::Guest.new("Bob", 1)]
moments = [Ara4354::Moment.new("19:00", "arrival"), Ara4354::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4354.tasks_done(tasks)}/#{tasks.size} (#{Ara4354.progress(Ara4354.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4354.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4354.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4354.budget_share(195.5, guests.size)}"
puts Ara4354.retrospective(moments, lang)
puts Ara4354.welcome("Allyson", lang)
