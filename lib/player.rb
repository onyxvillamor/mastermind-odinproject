class Player
  def initialize(type)
    @type = type
  end

  def guess
    if @type == :human
      print "Enter 4 colors (R G B Y O P): "
      gets.upcase.split
    else
      Array.new(4) { Code::COLORS.sample }
    end
  end
end
