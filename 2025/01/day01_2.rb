position = 50 # 50 is starting position
nr_of_zero = 0

file = File.new("input_test.txt", "r")
while (line = file.gets)
    direction = line.slice!(0)
    rotate = line.to_i
    if rotate.abs >= 100
        puts rotate        
        nr_of_zero += rotate.abs / 100        
        rotate = rotate
    end

    if direction == "L"
        position -= rotate
        if position < 0
            position = 100 - (position.abs % 100)
            nr_of_zero += 1
        end
    else
        position += rotate
        if position > 99
            position = 0 + (position.abs % 100) 
            nr_of_zero += 1
        end
    end    
    position = 0 if position == 100
    nr_of_zero += 1 if position == 0

    break if position >= 100
end
file.close
puts nr_of_zero
