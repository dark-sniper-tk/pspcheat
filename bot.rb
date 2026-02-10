#frozen_string_literal: true
require 'telegem'
require 'dotenv/load'
require_relative 'start'
require_relative 'search'
bot = Telelgem.new(ENV['BOT_TOKEN'])
 
puts "init.."

Start.new(bot)
Search.new(bot)

puts "inited starting all bot modes "

bot.start_polling

puts "bot has started"