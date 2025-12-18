def sort_intervals (intervals)
    n = intervals.size

    for i in 0..(n - 2)
        for j in (i + 1)..(n - 1)
            change = false

            if intervals[i][0] > intervals[j][0]
                change = true
            elsif intervals[i][0] == intervals[j][0] && intervals[i][1] > intervals[j][1]
                change = true
            end

            if change
                aux = intervals[i]
                intervals[i] = intervals[j]
                intervals[j] = aux
            end
        end
    end

    return intervals
end

file = File.open("input.txt")
data = file.read

data_sections = data.split("\n\n")

unsplit_intervals = data_sections[0].split("\n")
intervals = []
unsplit_intervals.each_with_index do |interval, index|
    intervals[index] = interval.split("-").map(&:to_i)
end

sort_intervals(intervals)

# ingredients = data_sections[1].split("\n").map(&:to_i)

solution = 0
right = -10000000000

for interval in intervals
    if right < interval[0]
        solution += interval[1] - interval[0] + 1
    elsif right < interval[1]
        solution += (interval[1] - interval[0] + 1) - (right - interval[0] + 1)
    end

    right = [right, interval[1]].max
end

puts solution

# 10 11 12 13 14
#       12 13 14 15 16 17 18

# 3 4 5 6 7 8 9 10 11
#     5 6 7