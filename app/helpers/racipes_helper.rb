module RecipesHelper
  def difficulty_badge(difficulty)
    case difficulty
    when "easy"
      "★☆☆"
    when "medium"
      "★★☆"
    when "hard"
      "★★★"
    end
  end
end