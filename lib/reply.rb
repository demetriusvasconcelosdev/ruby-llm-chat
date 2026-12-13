class Reply
  def initialize(client)
    @client = client
  end

  def call(thread, text)
    thread.messages.each { |m| @client.add_message(role: m.role.to_sym, content: m.body) }
    response = @client.ask(text).content
    thread.class.transaction do
      thread.messages.create!(role: 'user', body: text)
      thread.messages.create!(role: 'assistant', body: response)
    end
  end
end
