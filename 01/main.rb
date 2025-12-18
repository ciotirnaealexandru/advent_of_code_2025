# read file
file = File.open("input.txt")
file_data = file.read

# process words
words = file_data.split("\n")

current_pin = 50
result = 0

for word in words
    letters = word.split("")

    direction = letters[0]
    count = "#{letters[1]}#{letters[2]}#{letters[3]}#{letters[4]}".to_i

    puts "direction: #{direction} count: #{count}"

    initial_pin = current_pin

   if direction == "R"
        current_pin += count
        result += current_pin / 100 
    else
        result += (current_pin + 99) / 100 - (current_pin - count + 99) / 100
        current_pin -= count
    end

    current_pin = current_pin % 100

    puts "current pin: #{current_pin} current score: #{result}"
    puts ""
end

puts result