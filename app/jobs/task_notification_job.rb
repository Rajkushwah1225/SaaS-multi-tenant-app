class TaskNotificationJob < ApplicationJob
  queue_as :default

  def perform(task_id)
    task = Task.find(task_id)
    SlackNotifier.send("Task Created: #{task.title}")
  end
end
