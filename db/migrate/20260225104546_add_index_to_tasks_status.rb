class AddIndexToTasksStatus < ActiveRecord::Migration[8.0]
  def change
    add_index :tasks, :status
  end
end
