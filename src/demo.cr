# Command-line demo for ARA 6129 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara6129"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara6129.summary(lang)
puts Ara6129::FUNC[lang]
puts Ara6129.privacy_note(lang)
puts
puts "== Ideas =="
Ara6129::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara6129.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Leisure notes =="
Ara6129.leisure_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Budget per day (700 over 7 days): #{Ara6129.budget_per_day(700.0, 7)}"
puts "Water for 3h at 31C: #{Ara6129.water_liters(3.0, 31.0)}L"
puts "Trail 9km at 3km/h: #{Ara6129.trail_time_hours(9.0, 3.0)}h"
puts "Sunscreen reapplications in 5h: #{Ara6129.sunscreen_reapplications(5.0)}"
puts "Collection 18/24: #{Ara6129.collection_progress(18, 24)}%"
tasks = [Ara6129::Task.new("bookings", true), Ara6129::Task.new("pack")]
records = [Ara6129::Record.new("beach kit", 1, true), Ara6129::Record.new("documents", 1)]
moments = [Ara6129::Moment.new("09:00", "start"), Ara6129::Moment.new("17:30", "sunset")]
puts "Tasks: #{Ara6129.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara6129.checked_count(records)}/#{records.size}"
puts Ara6129.retrospective(moments, lang)
