class CreateCards < ActiveRecord::Migration[8.1]
  def change
    create_table :cards do |t|
      t.string :rank, null: false
      t.string :suit, null: false

      t.timestamps
    end
  end
end
