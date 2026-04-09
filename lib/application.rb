class Application
  def perform
    loop do
      game = Game.new
      game.play

      puts "Rejouer ? (y/n)"
      answer = gets.chomp.downcase
      break if answer != "y"
    end
  end
end