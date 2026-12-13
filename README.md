# Chat com IA usando RubyLLM

Store chat threads in SQLite and send contextual prompts to RubyLLM.

## Run locally

Use Ruby 3.4 and Bundler. Set OPENAI_API_KEY in your shell, then run `bundle install` and `bundle exec ruby app.rb`. POST /chats with form field title. POST /chats/1/messages with text. GET /chats/1 returns the history.

Local single-user demo. Sending messages transmits chat history to the configured provider and can incur charges.

## Project structure

Sinatra owns HTTP routes. Reply receives a model client and writes message pairs atomically through the conversation record.
