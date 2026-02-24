# frozen_string_literal: true

# == Schema Information
# Table name: decks
#  id         :integer          not null, primary key
#  created_at :datetime         not null
#  updated_at :datetime         not null
class Deck < ApplicationRecord
  has_many :cards, -> { order(position: :asc) }, dependent: :destroy

  after_create_commit :build_standard_deck

  # Method to create a standard deck of 52 cards
  def build_standard_deck
    CardConstants::SUITS.each_with_index do |suit, index|
      CardConstants::RANKS.each_with_index do |rank, rank_index|
        self.cards << Card.find_or_create_by!(suit: suit, rank: rank, position: index * 13 + rank_index)
      end
    end
  end

  # Method to shuffle the deck of cards
  def shuffle
    cards.shuffle.each_with_index do |card, index|
      card.update(position: index)
    end
  end
end
