# README

## Exercise 3: Clean green fields project

This will asses your

- Ability to design solutions
- Ability to decompose problems
- Knowledge of clean architecture
- Knowledge of continuous delivery and devops 
- Ability to identify constraints and assumptions
- Awareness of cognitive biases
- Test driven development skills

> **As** an enthusiastic card player and developer
>
> **I want to** create a program to play cards against the computer
>
> **So that** when I am bored I can play against an intelligent opponent.


### Constraints

Unsure of what UI to build for, or what card game I should code for. We will
figure that out later. At this stage I know I need a concept of a Deck, Cards
and the ability to Shuffle them.

How would you setup your new solution and why?

- Show me your initial to do list with some reasoning, for example:
  - Development environment setup
  - Scaffold / structure of your solution
  - What would your delivery pipeline look like
- Scaffold your solution
  - See how much you can scaffold out to hand to your future self or another 
    team member to continue with

---

### Assumptions

- Web application rather than App or Terminal game
- Standard playing cards
- 52 total unique cards
- Ace -> King
- 4 suits. hearts, diamonds, spades, clubs
- Conntinous Development for Ruby on Rails can be pretty simple as we aren't planning on a large scale multiplayer browser game. 
- Decks can change based on the game so we want to use a model rather than a service.

### Decide on environment setup

- Ruby on Rails
	- Simple to set up.
	- Easy to create a replaceable front end for.
	- Not the most optimal but I am familiar with it.
- Gems
	- Rubocop - Clean Code 
	- Byebug - Debugging in specs
	- RSpec - Unit Testing suite
- Build artifacts
	- Docker
- Auto documentation
	- Yard if needed
- Version control
	- Github
- Pipeline
	- CircleCI or other
- Storage/monitoring
  - AWS

### Todo-list
#### Define MVP
- [x] Create a deck of cards object that can be shuffled

#### Out of scope
- Front/Views
- Controllers

#### PR 1
  - [x] Cards table/model
  - [x] Suit string
  - [x] Rank string
  - [x] Seed file for 52 unique cards
  - [x] Validate unique suit and rank
  - [x] RSpec test

#### PR 2
  - [x] Add deck table/model
  - [x] Add migration to add `position` and `deck` reference to card
  - [x] Add a `has_many :cards` association to deck
    - [x] Add `belongs_to :deck` association to card
  - [x] Build a deck on create with 52 unique cards by default
  - [x] Order cards in deck by position
  - [x] Deck can be shuffled
    - [x] New order is maintained
	
### Define future work
- [ ] Controller/Views 
	- [ ] Single char with suit is fine for now
- [ ] Shuffle button - repeatable controller action for now.
- [ ] Deal a hand (changeable size + constraints)
- [ ] Some sort of ranking system `ace: 1|14, king: 13` etc
- [ ] Suit priority `clubs < spades < diamonds < hearts` ? 
	- [ ] maybe leave this for rules implementation?
- [ ] Decide on game
- [ ] EPIC - Front end stylization
- [ ] EPIC - Implement rules of game
	- [ ] Existing resources? or from scratch?
- [ ] EPIC - Add an "AI bot" as a opponent
	- [ ] Difficulty scaling?
	- [ ] Can we utilize existing AI tools?
- [ ] EPIC - Add a User to track scores
- [ ] EPIC - Add secure login feature to play on different devices

---

### Architecture Decision Record

Document one significant design decision you made, including:

- Alternative approaches you considered and why you chose your approach

I think the biggest decision I made aside from choosing ruby on rails was 
to go with a deck table/model rather than just using a service. 
I think a service would have been faster to implement but a model has more scalability. 
A service could make a lot of sense though as we probably don't care about keeping the deck after the game is over. 
Unless we want to replay the same game possibly. But that could be solved with local storage and a JSON blob maybe?

- What you learned or what surprised you during the implementation

Something I learned was a bit more detail on how pipelines are designed and deployed. 
They are all tools I have used before but but have never had to think about implementing from scratch, so it was interesting learning more about it and what I would choose to implement.

In terms of during the implementation section I learned how the `.github/workflow/ci.yml` file works. 
I initially didn't remove minitest correctly and my builds were failing. 
So I did a dive into github actions and learned a bit about how I can utilize that better.

- What would you do given more time

Since finishing I think I would have liked to make a join table for cards and decks through a has_and_belongs_to_many association instead.
It is something that could be raised in a future story. 

I would also implement a front end so that you could see the order and click shuffle without needing to go into a console. 
Most of what I want to achieve is covered in the future work in priority order.