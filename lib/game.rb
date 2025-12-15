require_relative "code"
require_relative "player"

class Game
  MAX_TURNS = 12

  def initialize
    puts "Choose role: 1 = Guesser, 2 = Code Maker"
    choice = gets.chomp

    if choice == "1"
      @secret = Code.new
      @player = Player.new(:human)
    else
      puts "Enter your secret code:"
      @secret = Code.new(gets.upcase.split)
      @player = Player.new(:computer)
    end
  end

  def play
    turns = MAX_TURNS

    while turns > 0
      puts "\nTurns left: #{turns}"
      guess = @player.guess
      exact, color_only = @secret.feedback(guess)

      puts "Feedback: ● #{exact} | ○ #{color_only}"

      if exact == 4
        puts "Code cracked!"
        return
      end

      turns -= 1
    end

    puts "Game over! Secret was #{@secret.pegs.join}"
  end
end
