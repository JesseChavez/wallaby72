class CreateStories < ActiveRecord::Migration[7.2]
  def change
    create_table :stories do |t|
      t.references :account, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.string :title
      t.boolean :active
      t.datetime :publish_on
      t.integer :likes
      t.integer :dislikes
      t.text :content

      t.timestamps
    end
  end
end
