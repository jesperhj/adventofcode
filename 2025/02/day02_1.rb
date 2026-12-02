id_ranges = []

file = File.new("input.txt", "r")
while (line = file.gets)
    id_ranges << line.strip.split(",")
end
file.close
