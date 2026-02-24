# frozen_string_literal: true

# == Schema Information
# Table name: cards
#  id         :integer          not null, primary key
#  rank       :string           not null
#  suit       :string           not null
#  deck_id    :integer          foreign key
#  position   :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
class Card < ApplicationRecord
  # Defined in config/initializers/constants.rb
  include CardConstants

  belongs_to :deck, optional: true

  # Validate presence and inclusion of rank and suit
  validates :rank, presence: true, inclusion: { in: RANKS }
  validates :suit, presence: true, inclusion: { in: SUITS }

  # This is not strictly necessary since we are seeding a standard deck,
  # but it ensures data integrity if cards are created through other means

  # Ensure uniqueness of rank and suit combination
  # validates_uniqueness_of :rank, scope: :suit
  # Commented out as it may not be necessary
end
