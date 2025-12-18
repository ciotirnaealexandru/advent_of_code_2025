file = File.open("input.txt")
data = file.read
lines = data.split("\n")

solution = 0

for line in lines
    digits = line.split("")

    selected_digits = []

    for i in 0..digits.size()-1
        digits[i] = digits[i].to_i
    end

    left = 0
    right = digits.size() - 1

    for i in 0..11
        inverse = 12 - i - 1
        current_max_digit_position = -1
        current_max_digit = -1

        for j in left..right-inverse
            if digits[j] > current_max_digit
                current_max_digit = digits[j]
                current_max_digit_position = j
            end
        end

        selected_digits[i] = current_max_digit
        left = current_max_digit_position + 1
    end

    current_solution = 0
    pow = 1
    for i in 0..11
        current_solution += pow * selected_digits[12 - i - 1]
        pow *= 10
    end

    solution += current_solution

    puts(current_solution)
end

puts solution