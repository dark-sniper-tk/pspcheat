#frozen_string_literal: true
class Search 
  def initialize(bot)
    @bot = bot
    search_handler
  end 
  def search_handler
    @bot.command 'search' do |ctx|
      args = ctx.command_args
      if args.empty?
        ctx.reply("please provide a game name to search for cheats")
      else 
        game_name = args.join("_").downcase
        search = search_for_cheats(game_name)
       if search.empty?
        ctx.reply("no cheats found for #{game_name}")
       else
        first_match = File.open(search.first, "rb")
       ctx.document(first_match, caption: "cheats for #{game_name}")
       end 
      end 
    end 
  end 
  def search_for_cheats(game_name)
     matches = Dir.glob("cheats/**/#{game_name}*.txt", File::FNM_CASEFOLD)
     if matches.empty?
      []
     else 
      matches
  end
end 
end 