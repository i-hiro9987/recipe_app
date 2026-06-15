categories = [
  {name: '和食', description: '日本の伝統的な料理'},
  {name: '洋食', description: '西洋風の料理'},
  {name: '中華', description: '中国料理'},
  {name: 'イタリアン', description: 'イタリア料理'}
]

categories.each do |cat|
  Category.find_or_create_by!(name: cat[:name]) do |category|
    category.description = cat[:description]
  end
end

puts "#{Category.count} categories created"

ingredients = [
  {name: '鶏肉', unit: 'g'},
  {name: '卵', unit: '個'},
  {name: '玉ねぎ', unit: '個'},
  {name: '米', unit: 'g'},
  {name: 'トマト', unit: '個'},
  {name: 'パスタ', unit: 'g'}
]

ingredients.each do |ing|
  Ingredient.find_or_create_by!(name: ing[:name]) do |ingredient|
    ingredient.unit = ing[:unit]
  end
end

puts "#{Ingredient.count} ingredients created"

japanese = Category.find_by(name: '和食')
Recipe.find_or_create_by!(title: '親子丼') do |recipe|
  recipe.description = ''
  recipe.cooking_time = 30
  recipe.difficulty = :easy
  recipe.status = :published
  recipe.category = japanese
  recipe.serving = 2
end

puts "#{Recipe.count} recipes created"


