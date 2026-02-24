# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create a standard deck of cards
# This will create 52 cards with all combinations of ranks and suits
# Only seed cards in development and test environments to avoid unnecessary records in production
if Rails.env.development? || Rails.env.test?
  Rails.logger.info "Seeding cards..."
  ::CardConstants::SUITS.each do |suit|
    ::CardConstants::RANKS.each do |rank|
      Card.find_or_create_by!(suit: suit, rank: rank)
    end
  end
  Rails.logger.info "Finished seeding cards."
else
  Rails.logger.info "Skipping card seeding in production environment."
end
