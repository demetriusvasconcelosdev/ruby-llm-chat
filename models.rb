require 'active_record'
ActiveRecord::Base.establish_connection(adapter: 'sqlite3', database: 'chat.sqlite3')
ActiveRecord::Schema.define do
  create_table(:chats, if_not_exists: true) { |t| t.string :title, null: false }
  create_table(:messages, if_not_exists: true) do |t|
    t.references :chat, null: false
    t.string :role
    t.text :body
  end
end
class Chat < ActiveRecord::Base
  has_many :messages, -> { order(:id) }, dependent: :destroy
end
class Message < ActiveRecord::Base
  belongs_to :chat
end
