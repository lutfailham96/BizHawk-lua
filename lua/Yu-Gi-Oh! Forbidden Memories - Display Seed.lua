-- seed memory address
local SEED_ADDR = 0x000FE6F8

-- set initial seed index to -2 so that the first RNG update will be index 0
local seed_index_offset = 2
local seed_index = 0 - seed_index_offset
local last_seed = nil
local seed = mainmemory.read_u32_be(SEED_ADDR)

-- update seed index based on RNG updates
local function update_seed_index()
    -- seed initial address
    seed = mainmemory.read_u32_be(SEED_ADDR)

    -- initialize last_seed on first frame
    if last_seed == nil then
        last_seed = seed
    end

    -- detect RNG update (value changed)
    if seed ~= last_seed then
        seed_index = seed_index + 1
        last_seed = seed
    end
end

-- display seed info on screen
local function display_seed_info()
    gui.text(10, 10, string.format("Seed       : %08X", seed))
    -- gui.text(10, 25, string.format("Seed index: %d", math.max(seed_index, 0)))
    -- use simple logic instead of math.max to avoid negative seed index display
    if seed_index > 0 then
        gui.text(10, 25, string.format("Seed index : %d", seed_index))
    else
        gui.text(10, 25, string.format("Seed index : 0"))
    end
end

-- main loop function
local function main_loop()
    -- update seed index and display seed info
    update_seed_index()
    display_seed_info()

    -- advance to next frame
    emu.frameadvance()
end

-- main loop
while true do
    main_loop()
end
