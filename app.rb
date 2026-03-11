require 'bundler'
Bundler.require

require_relative 'lib/player'
require_relative 'lib/game'

puts "------------------------------------------------"
puts "Bienvenue sur 'ILS VEULENT TOUS MA POO' !"
puts "Le but du jeu est d'être le dernier survivant !"
puts "------------------------------------------------"

player1 = Player.new("Josiane")
player2 = Player.new("José")

puts "Voici l'état de chaque joueur :"
player1.show_state
player2.show_state

puts "------------------------------"
puts "Début du combat !"
puts "------------------------------"

while player1.life_points > 0 && player2.life_points > 0

  puts "Nouveau tour :"

  player1.attacks(player2)

  if player2.life_points <= 0
    break
  end

  player2.attacks(player1)

  puts "------------------------------"
  player1.show_state
  player2.show_state
  puts "------------------------------"

end

puts "La partie est terminée !"
