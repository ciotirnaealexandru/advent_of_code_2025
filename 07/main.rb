file = File.open("input.txt")
data = file.read

lines = data.split("\n")
n = lines.length
m = lines[0].length
mat = Array.new(n) { Array.new(m) }

lines.each_with_index do |line, i|
    mat[i] = line.split("")
    for j in 0..m
        if mat[i][j] == "S"
            mat[i][j] = 1
        elsif mat[i][j] == "."
            mat[i][j] = 0
        end
    end
end

for i in 0..(n - 2)
    for j in 0..(m - 1)
        if mat[i][j] != "^"
            if mat[i + 1][j] == "^"
                mat[i + 1][j - 1] += mat[i][j]
                mat[i + 1][j + 1] += mat[i][j]
            else
                mat[i + 1][j] += mat[i][j]
            end
        end
    end
end

puts mat[n - 1].sum