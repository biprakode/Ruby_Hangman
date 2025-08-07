# game.rb
require_relative 'reader'

module HangMan
  class Game
    def initialize(path="TheOdinProject/RubyPractice/rubyProjects/HangMan/word_dict.txt")
      @word_reader = WordReader.new(path)
      @word_dict = @word_reader.word_dict
      @key_word = ""
      @wrong_guesses = 0
      @max_wrong_guesses = 7
      @guessed_letters = []
    end
    
    def get_random_word
      @key_word = random_word
    end
    
    def random_word
      available_lengths = @word_dict.keys.select { |length| length >= 4 }      
      random_len = available_lengths.sample
      word = @word_dict[random_len].sample
    end
    
    def word_hider(num_letters_to_reveal = 1)
      word = @key_word
      return word if word.empty?
      
      num_letters_to_reveal = [num_letters_to_reveal, word.length - 1].min
      num_letters_to_reveal = [num_letters_to_reveal, 0].max
      
      revealed_positions = (0...word.length).to_a.sample(num_letters_to_reveal)
      
      word.chars.map.with_index do |char, index|
        revealed_positions.include?(index) ? char : '_'
      end.join(' ')
    end
    
    def reveal_character(hidden_word, ch)
      indices = find_all_char_indices(ch, @key_word)
      hidden_array = hidden_word.split(' ')
      
      indices.each do |index|
        hidden_array[index] = @key_word[index] if index < hidden_array.length
      end
      
      hidden_array.join(' ')
    end
    
    def find_all_char_indices(char, string = @key_word)
      indices = []
      string.chars.each_with_index do |c, i|
        if c.downcase == char.downcase
          indices << i
        end
      end
      indices
    end
    
    def draw_hangman(step)
      hangman_stages = [
        "",
        "  _______\n  |/    |\n  |\n  |\n  |\n  |\n__|___",
        "  _______\n  |/    |\n  |    (_)\n  |\n  |\n  |\n__|___",
        "  _______\n  |/    |\n  |    (_)\n  |     |\n  |\n  |\n__|___",
        "  _______\n  |/    |\n  |    (_)\n  |    \\|\n  |\n  |\n__|___",
        "  _______\n  |/    |\n  |    (_)\n  |    \\|/\n  |\n  |\n__|___",
        "  _______\n  |/    |\n  |    (_)\n  |    \\|/\n  |     |\n  |\n__|___",
        "  _______\n  |/    |\n  |    (_)\n  |    \\|/\n  |     |\n  |    / \\\n__|___"
      ]
      
      puts hangman_stages[step] if step < hangman_stages.length
    end
    
    def game_won?(hidden_word)
      hidden_word.gsub(' ', '') == @key_word
    end
    
    def play
      get_random_word
      puts "\n=== Welcome to HangMan! ==="
      puts "Word length: #{@key_word.length} letters"
      puts "Maximum wrong guesses: #{@max_wrong_guesses}"
      
      num_reveal = @key_word.length > 6 ? 2 : 1
      hidden_word = word_hider(num_reveal)
      
      @wrong_guesses = 0
      @guessed_letters = []
      
      while @wrong_guesses < @max_wrong_guesses
        puts "\n" + "="*40
        puts "Word: #{hidden_word}"
        puts "Wrong guesses: #{@wrong_guesses}/#{@max_wrong_guesses}"
        puts "Guessed letters: #{@guessed_letters.join(', ')}" unless @guessed_letters.empty?
        
        print "Guess a character: "
        guess = gets.chomp.downcase
        
        if guess.length != 1 || !guess.match?(/[a-z]/)
          puts "Please enter a single letter."
          next
        end
        
        if @guessed_letters.include?(guess)
          puts "You already guessed '#{guess}'. Try a different letter."
          next
        end
        
        @guessed_letters << guess
        
        if @key_word.include?(guess)
          puts "Good guess!"
          hidden_word = reveal_character(hidden_word, guess)
          
          if game_won?(hidden_word)
            puts "\n🎉 Congratulations! You guessed the word: #{@key_word.upcase} 🎉"
            return true
          end
        else
          @wrong_guesses += 1
          puts "Wrong guess!"
          draw_hangman(@wrong_guesses)
          
          if @wrong_guesses >= @max_wrong_guesses
            puts "\n💀 Game over! The word was: #{@key_word.upcase} 💀"
            return false
          end
        end
      end
    end
  end
end