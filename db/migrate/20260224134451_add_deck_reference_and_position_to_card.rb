class AddDeckReferenceAndPositionToCard < ActiveRecord::Migration[8.1]
  def change
    add_reference :cards, :deck, foreign_key: true
    add_column :cards, :position, :integer
  end
end
