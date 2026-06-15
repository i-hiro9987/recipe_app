class AddServingToRecipes < ActiveRecord::Migration[6.0]
  def change
    add_column :recipes, :serving, :integer
  end
end
