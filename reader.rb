module HangMan
  class WordReader
    def initialize(path="TheOdinProject/RubyPractice/rubyProjects/HangMan/word_dict.txt")
      @word_dict = file_reader(path)
    end
    
    def file_reader(path)
      word_dict = {}
      
      # Handle file not found gracefully
      begin
        words = IO.readlines(path)
        words.each do |word|
          word = word.strip.downcase
          next if word.empty?
          word_length = word.length
        
        if word_dict.key?(word_length)
          word_dict[word_length].push(word)
        else
          word_dict[word_length] = [word]
        end
      end
      end
      
      word_dict
    end
    
    def word_dict
      @word_dict
    end
    
    def words_by_length(length)
      @word_dict[length] || []
    end
  end
end