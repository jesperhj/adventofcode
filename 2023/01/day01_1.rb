sum = 0
file = File.new("input.txt", "r")
while (line = file.gets)
  res = line.scan(/\d/).join('')

  unless res.nil?
    sum  += (res[0]+res[-1]).to_i
  end
end
puts sum
