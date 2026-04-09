class Game
  def initialize
    puts "Nom du joueur 1 (X) :"
    print "> "
    name1 = gets.chomp

    puts "Nom du joueur 2 (O) :"
    print "> "
    name2 = gets.chomp

    @players = [
      Player.new(name1, "X"),
      Player.new(name2, "O")
    ]

    @board = Board.new
    @current_player = @players[0]
  end

  def switch_player
    @current_player = (@current_player == @players[0]) ? @players[1] : @players[0]
  end

  def play
    loop do
      Show.display(@board)

      puts "#{@current_player.name}, choisis une case (ex: A1) :"
      print "> "
      move = gets.chomp.upcase

      unless @board.play_turn(move, @current_player.symbol)
        puts "Case invalide !"
        sleep(1)
        next
      end

      if @board.victory?
        Show.display(@board)
        puts "🎉 #{@current_player.name} a gagné !"
        break
      end

      if @board.full?
        Show.display(@board)
        puts "🤝 Match nul !"
        break
      end

      switch_player
    end
  end
end