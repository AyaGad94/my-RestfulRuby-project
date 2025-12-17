class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      # t.string :title
       t.string :title, null: false
      t.text :description
      # t.string :status
       #t.string :status, default: "in_progress"   # todo | in_progress | done
       t.integer :status, default: 0
      # t.integer :priority
      t.integer :priority, default: 2     # 1-high,2-medium,3-low
      t.date :due_date
      t.references :project, null: false, foreign_key: true

      t.timestamps
    end
  end
end
