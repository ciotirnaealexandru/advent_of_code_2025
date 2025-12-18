file = File.open("input.txt")
data = file.read
ranges = data.split(",")
invalid = 0

def check_if_valid num
    digits = 0
    copy = num

    while copy != 0
        copy = copy / 10
        digits += 1
    end

    
    for i in 1..digits/2
        if digits % i == 0
            pow = 1
            for j in 1..i
                pow *= 10
            end

            valid = true
            copy = num

            a = copy % pow
            copy = copy / pow
            for j in 1..(digits / i - 1)
                b = a
                a = copy % pow
                copy = copy / pow

                if a != b
                    valid = false
                end
            end

            if valid
                return false
            end
        end
    end

    return true
end

solution = 0

for range in ranges
    limits = range.split("-")
    a = limits[0].to_i
    b = limits[1].to_i

    for i in a..b
        if !check_if_valid(i)
            solution += i
        end
    end
end

puts solution