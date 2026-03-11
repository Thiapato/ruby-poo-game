require_relative 'lib/game'

puts "------------------------------------------------"
puts "Bienvenue sur 'ILS VEULENT TOUS MA POO' !"
puts "Le but du jeu est d'être le dernier survivant !"
puts "------------------------------------------------"

puts "Quel est ton nom ?"
print "> "
name = gets.chomp

my_game = Game.new(name)

while my_game.still_ongoing?

  my_game.show_players
  my_game.menu

  print "> "
  choice = gets.chomp

  my_game.menu_choice(choice)

  my_game.enemies_attack

end

my_game.end
