require_relative 'game'
class HangManRunner
  def initialize
    @games_played = 0
    @games_won = 0
    @games_lost = 0
  end
  
  def display_welcome
    puts <<~WELCOME
    
    ██╗  ██╗ █████╗ ███╗   ██╗ ██████╗ ███╗   ███╗ █████╗ ███╗   ██╗
    ██║  ██║██╔══██╗████╗  ██║██╔════╝ ████╗ ████║██╔══██╗████╗  ██║
    ███████║███████║██╔██╗ ██║██║  ███╗██╔████╔██║███████║██╔██╗ ██║
    ██╔══██║██╔══██║██║╚██╗██║██║   ██║██║╚██╔╝██║██╔══██║██║╚██╗██║
    ██║  ██║██║  ██║██║ ╚████║╚██████╔╝██║ ╚═╝ ██║██║  ██║██║ ╚████║
    ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝ ╚═════╝ ╚═╝     ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝
    
    Welcome to the Ultimate HangMan Game!
    
    WELCOME
  end
  
  def display_menu
    puts "\n" + "="*50
    puts "HANGMAN GAME MENU"
    puts "="*50
    puts "1. Play New Game"
    puts "2. View Game Statistics"
    puts "3. Game Rules"
    puts "4. Exit"
    puts "="*50
    print "Choose an option (1-4): "
  end
  
  def display_rules
    puts <<~RULES
    
    📋 HANGMAN GAME RULES:
    
    🎯 Objective: Guess the hidden word by suggesting letters
    
    📝 How to Play:
    • A random word is selected and some letters are revealed
    • Guess one letter at a time
    • Correct guesses reveal all instances of that letter
    • Wrong guesses add parts to the hangman drawing
    • You have 7 wrong guesses before you lose
    
    ✅ Win Condition: Guess all letters before the drawing is complete
    ❌ Lose Condition: Complete the hangman drawing (7 wrong guesses)
    
    💡 Tips:
    • Start with common vowels (a, e, i, o, u)
    • Try common consonants (r, s, t, l, n)
    • Pay attention to word length and revealed letters
    
    RULES
  end
  
  def display_stats
    puts "\n" + "="*40
    puts "GAME STATISTICS"
    puts "="*40
    puts "Games Played: #{@games_played}"
    puts "Games Won: #{@games_won}"
    puts "Games Lost: #{@games_lost}"
    
    if @games_played > 0
      win_percentage = (@games_won.to_f / @games_played * 100).round(1)
      puts "Win Rate: #{win_percentage}%"
    else
      puts "Win Rate: N/A"
    end
    puts "="*40
  end
  
  def play_game
    begin
      game = HangMan::Game.new
      @games_played += 1
      
      result = game.play
      
      if result
        @games_won += 1
        puts "\n🏆 Another victory! Well played!"
      else
        @games_lost += 1
        puts "\n💪 Don't give up! Try again!"
      end
      
    end
  end
  
  def run
    display_welcome
    
    loop do
      display_menu
      choice = gets.chomp
      
      case choice
      when '1'
        puts "\n🎮 Starting new game..."
        play_game
        
        # Ask if they want to play again
        puts "\nWould you like to play another game? (y/n): "
        play_again = gets.chomp.downcase
        next if play_again == 'y' || play_again == 'yes'
        
      when '2'
        display_stats
        
      when '3'
        display_rules
        
      when '4'
        puts "\n👋 Thanks for playing HangMan!"
        if @games_played > 0
          puts "Final Statistics:"
          display_stats
        end
        puts "Goodbye! 🎮"
        break
        
      else
        puts "❌ Invalid option. Please choose 1-4."
      end
      
      # Pause before showing menu again
      unless choice == '4'
        puts "\nPress Enter to continue..."
        gets
      end
    end
  end
end

if __FILE__ == $0
  runner = HangManRunner.new
  runner.run
end