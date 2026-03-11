require 'bundler'
Bundler.require

require_relative 'lib/player'

puts "------------------------------------------------"
puts "Bienvenue sur 'ILS VEULENT TOUS MA POO' !"
puts "Le but du jeu est d'être le dernier survivant !"
puts "------------------------------------------------"

puts "Quel est ton nom ?"
print "> "
user_name = gets.chomp

human_player = HumanPlayer.new(user_name)

player1 = Player.new("José")
player2 = Player.new("Josiane")

enemies = [player1, player2]

while human_player.life_points > 0 && enemies.any? { |enemy| enemy.life_points > 0 }

  puts
  human_player.show_state
  puts
  puts "Quelle action veux-tu effectuer ?"
  puts
  puts "a - chercher une meilleure arme"
  puts "s - chercher à se soigner"
  puts
  puts "attaquer un joueur en vue :"

  enemies.each_with_index do |enemy, index|
    if enemy.life_points > 0
      puts "#{index} - #{enemy.name} a #{enemy.life_points} points de vie"
    end
  end

  print "> "
  choice = gets.chomp

  if choice == "a"
    human_player.search_weapon

  elsif choice == "s"
    human_player.search_health_pack

  elsif choice == "0"
    human_player.attacks(player1)

  elsif choice == "1"
    human_player.attacks(player2)

  else
    puts "Choix invalide"
  end

  puts
  puts "Les autres joueurs t'attaquent !"

  enemies.each do |enemy|
    if enemy.life_points > 0
      enemy.attacks(human_player)
    end
  end

end

puts
puts "La partie est terminée"

if human_player.life_points > 0
  puts "BRAVO ! TU AS GAGNÉ !"
else
  puts "Tu as perdu..."
end
