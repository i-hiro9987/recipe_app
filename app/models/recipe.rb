class Recipe < ApplicationRecord
  before_save :normalize_title

  enum difficulty: {
    easy: 0,
    medium: 1,
    hard: 2,
  }

  enum status: {
    draft: 0,
    published: 1,
  }

  scope :published_recipes, -> { where(status: :published) }
  scope :easy_recipes, -> {where(difficulty: :easy)}
  scope :recent, -> { order(created_at: :desc) }
  scope :by_cooking_time, -> (max_time) {where("cooking_time <= ?", max_time)}

  validates :title, presence: true, length: { maximum: 100 }
  validates :cooking_time, numericality: { greater_than: 0 }, allow_nil: true
  validates :difficulty, presence: true
  validates :status, presence: true
  validate :cooking_time_reasonable

  belongs_to :category
  has_many :recipe_ingredients, dependent: :destroy
  has_many :ingredients, through: :recipe_ingredients

  private 

  def cooking_time_reasonable
    if cooking_time.present? && cooking_time > 600
      errors.add(:cooking_time, "は600分以内にしてください")
    end
  end

  def normalize_title
    self.title = title.strip if title.present?
  end
end
