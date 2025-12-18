file = File.open("input.txt")
data = file.read

lines = data.split("\n")
n = lines.size

nodes = []
lines.each_with_index do |line, i|
    nodes[i] = line.split(",").map(&:to_i)
end

# get adjacency matrix and initialize trees for nodes
trees = []
trees_count = []

adj = Array.new(n) { Array.new(n) }

for i in 0...n
    for j in 0...n
        adj[i][j] = Math.sqrt(((nodes[i][0] - nodes[j][0]) ** 2 ) + ((nodes[i][1] - nodes[j][1]) ** 2 ) + ((nodes[i][2] - nodes[j][2]) ** 2 ))
    end
    trees[i] = i
    trees_count[i] = 1
end

# create edges list
list_size = n * (n - 1) / 2
list = Array.new(list_size)
k = 0

for i in 0...n
    for j in (i + 1)...n
        list[k] = [adj[i][j], i, j]
        k += 1
    end
end

list = list.sort_by { |inner| inner[0] }
last_added = -1

for k in 0...list_size
    val = list[k][0]
    a = list[k][1]
    b = list[k][2]

    a_id = trees[a]
    b_id = trees[b]

    next if a_id == b_id
    
    last_added = k

    trees_count[a_id] += trees_count[b_id]
    trees_count[b_id] = 0

    trees.each_with_index do |tree, i|
        if trees[i] == b_id
            trees[i] = a_id
        end
    end
end

puts nodes[list[last_added][1]][0] * nodes[list[last_added][2]][0]