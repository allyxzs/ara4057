# Command-line demo for ARA 4057 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4057"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4057.summary(lang)
puts Ara4057.privacy_note(lang)
puts
puts "== Ideas =="
Ara4057::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4057.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4057.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4057.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4057::Task.new("venue", true), Ara4057::Task.new("cake")]
guests = [Ara4057::Guest.new("Ana", 1, true), Ara4057::Guest.new("Bob", 1)]
moments = [Ara4057::Moment.new("19:00", "arrival"), Ara4057::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4057.tasks_done(tasks)}/#{tasks.size} (#{Ara4057.progress(Ara4057.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4057.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4057.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4057.budget_share(195.5, guests.size)}"
puts Ara4057.retrospective(moments, lang)
puts Ara4057.welcome("Allyson", lang)
