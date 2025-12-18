file = File.open("input.txt")
data = file.read
lines = data.split("\n")

n = lines.length()
m = lines[0].length()
matrix = Array.new(n) { Array.new(m) }

i = 0
for line in lines
    elements = line.split("")
    j = 0
    for element in elements
        matrix[i][j] = element
        j += 1
    end
    i += 1
end

neigh = [[-1, -1], [-1, 0], [-1, 1], [0, -1], [0, 1], [1, -1], [1, 0], [1, 1]]

solution = 0
loop do
    current_step = 0

    for i in 0..n-1
        for j in 0..m-1
            if matrix[i][j] == "@"
                rolls = 0

                for k in 0..7
                    ii = i + neigh[k][0]
                    jj = j + neigh[k][1]

                    if ii >= 0 && ii < n && jj >= 0 && jj < m
                        if matrix[ii][jj] == "@"
                            rolls += 1
                        end
                    end 
                end

                if rolls < 4
                    current_step += 1
                    matrix[i][j] = '.'
                end
            end
        end
    end

    if current_step == 0
        break
    end

    solution += current_step
end

puts solution