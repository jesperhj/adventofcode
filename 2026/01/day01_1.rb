
ids = {}
sum = 1
file = File.new("input.txt", "r")
while (line = file.gets)
  id = line.strip().to_i
  ids[id] = ids[id].nil? ? 1 : ids[id] + 1
end
file.close

ids.sort_by { |id, count| -count }[0..2].each do |id, count|
  sum *= id
end
puts sum