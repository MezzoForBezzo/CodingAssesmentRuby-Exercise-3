# frozen_string_literal: true

# == Schema Information
# Table name: cards
#  id         :integer          not null, primary key
#  rank       :string           not null
#  suit       :string           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
class Card < ApplicationRecord
  # Define valid ranks and suits
  RANKS = %w[Ace 2 3 4 5 6 7 8 9 10 Jack Queen King].freeze
  SUITS = %w[Hearts Diamonds Clubs Spades].freeze

  # Validate presence and inclusion of rank and suit
  validates :rank, presence: true, inclusion: { in: RANKS }
  validates :suit, presence: true, inclusion: { in: SUITS }
end
