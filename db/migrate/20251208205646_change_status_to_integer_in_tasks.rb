class ChangeStatusToIntegerInTasks < ActiveRecord::Migration[8.1]
  def up
    # 1. Add new column
    add_column :tasks, :status_new, :integer, default: 0, null: false

    # 2. Copy data (map strings to integers if needed)
    Task.reset_column_information
    Task.find_each do |task|
      task.update_column(:status_new, case task.status
                                      when 'pending' then 0
                                      when 'in_progress' then 1
                                      when 'done' then 2
                                      else 0
                                      end)
    end

    # 3. Remove old column
    remove_column :tasks, :status

    # 4. Rename new column
    rename_column :tasks, :status_new, :status
  end

  def down
    add_column :tasks, :status_old, :string

    Task.reset_column_information
    Task.find_each do |task|
      task.update_column(:status_old, case task.status
                                      when 0 then 'pending'
                                      when 1 then 'in_progress'
                                      when 2 then 'done'
                                      else 'pending'
                                      end)
    end

    remove_column :tasks, :status
    rename_column :tasks, :status_old, :status
  end
end