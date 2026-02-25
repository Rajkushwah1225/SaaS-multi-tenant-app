class DailyReportJob < ApplicationJob
  def perform
    tasks = Task.where("created_at >= ?", 1.day.ago)
    puts "Total tasks created: #{tasks.count}"
  end
end
