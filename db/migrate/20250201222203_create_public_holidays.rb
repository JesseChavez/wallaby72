class CreatePublicHolidays < ActiveRecord::Migration[7.2]
  def change
    create_table :public_holidays do |t|
      t.date :holiday_date
      t.string :status_code
      t.text :notes

      t.timestamps
    end
  end
end
