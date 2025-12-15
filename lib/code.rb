class Code
  COLORS = %w[R G B Y O P]

  attr_reader :pegs

  def initialize(pegs = nil)
    @pegs = pegs || Array.new(4) { COLORS.sample }
  end

  def feedback(guess)
    exact = 0
    color_only = 0

    secret_copy = @pegs.dup
    guess_copy = guess.dup

    guess_copy.each_with_index do |peg, i|
      if peg == secret_copy[i]
        exact += 1
        secret_copy[i] = nil
        guess_copy[i] = nil
      end
    end

    guess_copy.compact.each do |peg|
      if secret_copy.include?(peg)
        color_only += 1
        secret_copy[secret_copy.index(peg)] = nil
      end
    end

    [exact, color_only]
  end
end
