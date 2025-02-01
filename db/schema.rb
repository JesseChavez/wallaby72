# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2025_02_01_222203) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "accounts", force: :cascade do |t|
    t.string "email"
    t.string "given_name"
    t.string "family_name"
    t.string "nickname", limit: 10
    t.boolean "unverified_email"
    t.boolean "status"
    t.string "encrypted_password"
    t.datetime "password_expires_at"
    t.boolean "daily_alerts"
    t.time "daily_alerts_at"
    t.integer "login_attempts"
    t.integer "max_login_attempts"
    t.time "start_online_at"
    t.time "finish_online_at"
    t.boolean "auto_online"
    t.date "birthday"
    t.binary "photo"
    t.decimal "cashback"
    t.decimal "credit", precision: 18, scale: 2
    t.float "starts"
    t.float "max_starts"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_accounts_on_email", unique: true
    t.index ["nickname"], name: "index_accounts_on_nickname"
  end

  create_table "categories", force: :cascade do |t|
    t.string "name", limit: 50
    t.boolean "relevant"
    t.decimal "score", precision: 4, scale: 3
    t.decimal "market_value", precision: 6, scale: 2
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "public_holidays", force: :cascade do |t|
    t.date "holiday_date"
    t.string "status_code"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "reviews", force: :cascade do |t|
    t.bigint "story_id", null: false
    t.integer "rate"
    t.string "autor"
    t.decimal "donation"
    t.decimal "market_value", precision: 6, scale: 2
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["story_id"], name: "index_reviews_on_story_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.integer "user_id"
    t.string "ip_address"
    t.decimal "latitude", precision: 12, scale: 6
    t.decimal "longitude", precision: 12, scale: 6
    t.boolean "ldap_auth"
    t.time "reset_time"
    t.datetime "blocked_at"
    t.text "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "stories", force: :cascade do |t|
    t.bigint "account_id", null: false
    t.bigint "category_id", null: false
    t.string "title"
    t.boolean "active"
    t.datetime "publish_on"
    t.integer "likes"
    t.integer "dislikes"
    t.text "content"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["account_id"], name: "index_stories_on_account_id"
    t.index ["category_id"], name: "index_stories_on_category_id"
  end

  add_foreign_key "reviews", "stories"
  add_foreign_key "stories", "accounts"
  add_foreign_key "stories", "categories"
end
