local diskAt0Counter = 0;
local position = 50
local data = {}
local file = io.open("day1.txt", "r")
local readFile = file:read("*all");
file:close()

function posCalc(input)
    local dir = input:sub(0,1)
    local step = tonumber(input:sub(2))
    local direction = 1 --R=1, L=-1
    print("Direction: "..dir.." Step: "..step)

    if dir == "R" then
        direction = 1
    elseif dir == "L" then
        direction = -1
    else
        error("No rotation detected",1)
    end

    position = (position + direction * step) % 100
    if position >= 100 then
        local exess = position - 100

        position = 0 + exess
    elseif position <= -1 then
        local exess = math.abs(position)
        position = 100 - exess
    end
end

for line in readFile:gmatch("([^\n]+)") do
    table.insert(data, line)
end
--print(data[1])



for i=1, #data do
    posCalc(data[i])
    print("Current position: "..position)
    if position == 0 then
        diskAt0Counter = diskAt0Counter + 1
    end
end
print("\n\nFinal position: "..position)
print("The disk was at position 0 a total of "..diskAt0Counter.." times.")