class SlackNotifier
  def self.send(message)
    HTTParty.post(
      ENV['SLACK_WEBHOOK'],
      body: { text: message }.to_json,
      headers: { 'Content-Type' => 'application/json' }
    )
  end
end
