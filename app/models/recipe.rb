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

  validates :title, presence: true, length: { maximum: 100 }
  validates :cooking_time, numericality: { greater_than: 0 }, allow_nil: true
  validates :difficulty, presence: true
  validates :status, presence: true
  validate :cooking_time_reasonable

  belongs_to :category

  private 

  def cooking_time_reasonable
    if cooking_time.present? && cooking_time > 600
      errors.add(:cooking_time, "は600分以内にしてください")
    end
  end
end
