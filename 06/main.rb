file = File.open("input.txt")
data = file.read

lines = data.split("\n")
matrix = []
lines.each_with_index do |line, index|
    matrix[index] = line.split(" ")
    if index != 4
        matrix[index] = matrix[index].map(&:to_i)
    end
end

solution = 0

m = matrix[0].size()
for j in 0..(m - 1)
    a = matrix[0][j]
    b = matrix[1][j]
    c = matrix[2][j]
    d = matrix[3][j]

    if matrix[4][j] == "*"
        solution += a * b * c * d
    elsif
        solution += a + b + c + d
    end
end

puts solution