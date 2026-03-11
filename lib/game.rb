require_relative 'player'

class Game

  attr_accessor :human_player, :enemies

  def initialize(name)
    @human_player = HumanPlayer.new(name)
    @enemies = []
    @enemies << Player.new("José")
    @enemies << Player.new("Josiane")
  end

  def show_players
    puts
    @human_player.show_state
  end

  def menu
    puts
    puts "Quelle action veux-tu effectuer ?"
    puts
    puts "a - chercher une meilleure arme"
    puts "s - chercher à se soigner"
    puts
    puts "attaquer un joueur :"

    @enemies.each_with_index do |enemy, index|
      if enemy.life_points > 0
        puts "#{index} - #{enemy.name} a #{enemy.life_points} points de vie"
      end
    end
  end

  def menu_choice(choice)

    case choice
    when "a"
      @human_player.search_weapon

    when "s"
      @human_player.search_health_pack

    when "0"
      @human_player.attacks(@enemies[0])

    when "1"
      @human_player.attacks(@enemies[1])

    else
      puts "Choix invalide"
    end

  end

  def enemies_attack
    puts
    puts "Les ennemis attaquent !"

    @enemies.each do |enemy|
      if enemy.life_points > 0
        enemy.attacks(@human_player)
      end
    end
  end

  def still_ongoing?
    return @human_player.life_points > 0 &&
           @enemies.any? { |enemy| enemy.life_points > 0 }
  end

  def end
    puts
    puts "La partie est terminée"

    if @human_player.life_points > 0
      puts "BRAVO ! TU AS GAGNÉ !"
    else
      puts "Tu as perdu..."
    end
  end

end
