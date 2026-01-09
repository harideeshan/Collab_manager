class Task < ApplicationRecord
  belongs_to :project

  # This is the line your error is looking for!
  enum :status, { todo: 0, doing: 1, done: 2 }, default: :todo

  # Real-time magic
  after_create_commit  -> { broadcast_append_to [project, :tasks], target: "tasks_todo" }
  after_update_commit  -> { broadcast_replace_to [project, :tasks] }
  after_destroy_commit -> { broadcast_remove_to [project, :tasks] }

  # Change target: "tasks_todo" to target: "tasks_#{status}"
  after_create_commit -> { broadcast_append_to [project, :tasks], target: "tasks_#{status}" }
end