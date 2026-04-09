class Board
  attr_accessor :cases

  def initialize
    @cases = {}
    ["A", "B", "C"].each do |row|
      (1..3).each do |col|
        pos = "#{row}#{col}"
        @cases[pos] = BoardCase.new(pos)
      end
    end
  end

  def play_turn(position, symbol)
    return false if @cases[position].nil? || @cases[position].value != " "
    @cases[position].value = symbol
    return true
  end

  def victory?
    combos = [
      ["A1","A2","A3"], ["B1","B2","B3"], ["C1","C2","C3"],
      ["A1","B1","C1"], ["A2","B2","C2"], ["A3","B3","C3"],
      ["A1","B2","C3"], ["A3","B2","C1"]
    ]

    combos.each do |combo|
      values = combo.map { |pos| @cases[pos].value }
      return true if values.uniq.length == 1 && values[0] != " "
    end
    false
  end

  def full?
    @cases.values.all? { |c| c.value != " " }
  end
end