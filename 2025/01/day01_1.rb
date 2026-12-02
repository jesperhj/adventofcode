position = 50 # 50 is starting position
nr_of_zero = 0

file = File.new("input.txt", "r")
while (line = file.gets)
    direction = line.slice!(0)
    if direction == "L"
        position -= line.to_i
        position = 100 - (position.abs % 100) if position < 0
    else
        position += line.to_i
        position = 0 + (position.abs % 100) if position > 99
    end    
    position = 0 if position == 100
    nr_of_zero += 1 if position == 0

    break if position >= 100
end
file.close
puts nr_of_zero
