class Recipe < ApplicationRecord
  enum difficulty: {
    easy: 0,
    medium: 1,
    hard: 2,
  }

  enum status: {
    draft: 0,
    published: 1,
  }

  belongs_to :category
end
