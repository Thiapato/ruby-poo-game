class Player

  attr_accessor :name, :life_points

  def initialize(name)
    @name = name
    @life_points = 10
  end

  # afficher l'état du joueur
  def show_state
    puts "#{@name} a #{@life_points} points de vie"
  end

  # recevoir des dégâts
  def gets_damage(damage)
    @life_points -= damage

    if @life_points <= 0
      @life_points = 0
      puts "Le joueur #{@name} a été tué !"
    end
  end

  # attaquer un autre joueur
  def attacks(other_player)
    puts "#{@name} attaque #{other_player.name}"

    damage = compute_damage

    puts "Il lui inflige #{damage} points de dommages"

    other_player.gets_damage(damage)
  end

  # calculer les dégâts
  def compute_damage
    rand(1..6)
  end

end


class HumanPlayer < Player

  attr_accessor :weapon_level

  def initialize(name)
    super(name)
    @life_points = 100
    @weapon_level = 1
  end

  # afficher l'état du joueur humain
  def show_state
    puts "#{@name} a #{@life_points} points de vie et une arme de niveau #{@weapon_level}"
  end

  # dégâts multipliés par le niveau d'arme
  def compute_damage
    rand(1..6) * @weapon_level
  end

  # chercher une nouvelle arme
  def search_weapon
    new_weapon_level = rand(1..6)

    puts "Tu as trouvé une arme de niveau #{new_weapon_level}"

    if new_weapon_level > @weapon_level
      @weapon_level = new_weapon_level
      puts "Youhou ! Elle est meilleure que ton arme actuelle : tu la prends."
    else
      puts "M@*#$... Elle n'est pas mieux que ton arme actuelle..."
    end
  end

  # chercher un pack de vie
  def search_health_pack
    dice = rand(1..6)

    if dice == 1
      puts "Tu n'as rien trouvé..."

    elsif dice >= 2 && dice <= 5
      puts "Bravo, tu as trouvé un pack de +50 points de vie !"
      @life_points += 50

    else
      puts "Waow, tu as trouvé un pack de +80 points de vie !"
      @life_points += 80
    end

    # limiter la vie à 100
    if @life_points > 100
      @life_points = 100
    end
  end

end
