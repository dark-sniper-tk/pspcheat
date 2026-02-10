class Start
  def initialize(bot)
    @bot = bot
    start_handler    
  end
  def start_handler
  @bot.command 'start' do |ctx|
    text = "welcome to ppspp cheat bot i can provide cheat to many ppsspp games"
    ctx.reply(text)
  end
end
end 