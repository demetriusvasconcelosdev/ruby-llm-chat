require 'sinatra'
require 'ruby_llm'
require_relative 'lib/chat_models'
require_relative 'lib/reply'
RubyLLM.configure { |c| c.openai_api_key = ENV.fetch('OPENAI_API_KEY') }
before { content_type :json }
error(ActiveRecord::RecordNotFound) { status 404; {}.to_json }
post('/chats') { Chat.create!(title: params.fetch('title', 'New chat')).to_json }
get('/chats') { Chat.all.to_json }
get('/chats/:id') { Chat.find(params[:id]).messages.to_json }
delete('/chats/:id') { Chat.find(params[:id]).destroy!; status 204 }
post '/chats/:id/messages' do
  thread = Chat.find(params[:id])
  text = params[:text].to_s.strip
  halt 422 if text.empty?
  client = RubyLLM.chat(model: ENV.fetch('CHAT_MODEL', 'gpt-4o-mini'))
  Reply.new(client).call(thread, text).to_json
end
