require 'rails_helper'

RSpec.describe Card, type: :model do
  describe 'validations' do
    context 'with valid attributes' do
      it 'is valid with valid attributes' do
        card = Card.new(rank: 'Ace', suit: 'Spades')
        expect(card).to be_valid
      end
    end

    context 'with invalid attributes' do
      it 'is not valid without a rank' do
        card = Card.new(suit: 'Hearts')
        expect(card).not_to be_valid
      end

      it 'is not valid without a suit' do
        card = Card.new(rank: 'King')
        expect(card).not_to be_valid
      end

      it 'is not valid with an invalid rank' do
        card = Card.new(rank: 'InvalidRank', suit: 'Clubs')
        expect(card).not_to be_valid
      end

      it 'is not valid with an invalid suit' do
        card = Card.new(rank: '10', suit: 'InvalidSuit')
        expect(card).not_to be_valid
      end
    end
  end
end
