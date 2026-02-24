require 'rails_helper'

RSpec.describe Deck, type: :model do
  describe '#build_standard_deck' do
    subject { Deck.new.build_standard_deck }

    context 'when building a standard deck' do
      it "creates 52 cards" do
        expect { subject }.to change { Card.count }.by(52)
      end

      context 'when the cards already exist' do
        before { Deck.create }

        it "doesn't create duplicate cards" do
          expect { subject }.not_to change { Card.count }
        end
      end
    end
  end

  describe '#shuffle' do
    subject { deck.shuffle }
    let!(:deck) { Deck.create }

    context 'when shuffling the deck' do
      it 'changes the position of the cards' do
        original_order = deck.cards.order(:position).pluck(:id)
        subject
        new_order = deck.cards.order(:position).pluck(:id)
        expect(new_order).not_to eq(original_order)
      end

      it "doesn't change the number of cards" do
        expect { subject }.not_to change { Card.count }
      end
    end
  end
end
