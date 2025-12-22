class CreateArticles < ActiveRecord::Migration[8.1]
  def change
    create_table :articles do |t|
      t.string :title
      t.string :url
      t.string :source
      t.text :summary

      t.timestamps
    end
  end
end
