-- seed memory address
local SEED_ADDR = 0x000FE6F8

-- set initial seed index to -2 so that the first RNG update will be index 0
local seed_index_offset = 2
local seed_index = 0 - seed_index_offset
local last_seed = nil
local seed = mainmemory.read_u32_be(SEED_ADDR)

-- define end seed index for different scenarios
local SEED_INDEX_START = {
    start_main_menu = 1,
    load_save = 85,
    free_duel = 288,
    opponent_select = 311,
}

-- define event triggered flags
local event_triggered = {
    start_main_menu = false,
    load_save = false,
    free_duel = false,
    opponent_select = false,
}

-- define opponent names
local OPPONENT = {
    simon_muran = "simon_muran",
    teana = "teana",
    jono = "jono",
    villager1 = "villager1",
    villager2 = "villager2",
    villager3 = "villager3",
    seto = "seto",
    heishin = "heishin",
    rex_raptor = "rex_raptor",
    weevil_underwood = "weevil_underwood",
    mai_valentine = "mai_valentine",
    bandit_keith = "bandit_keith",
    shadi = "shadi",
    yami_bakura = "yami_bakura",
    pegasus = "pegasus",
    isis = "isis",
    kaiba = "kaiba",
    mage_soldier = "mage_soldier",
    jono_2nd = "jono_2nd",
    teana_2nd = "teana_2nd",
    meadow_mage = "meadow_mage",
}

-- define opponent input mapping for different opponents
local OPPONENT_INPUT_MAP = {
    [OPPONENT.simon_muran] = {
        [0]  = {["D-Pad Right"] = true},
        [8] = {["X"] = true},
    },
    [OPPONENT.teana] = {
        [0]  = {["D-Pad Right"] = true},
        [8]  = {["D-Pad Right"] = true},        
        [16] = {["X"] = true},
    },
    [OPPONENT.jono] = {
        [0]  = {["D-Pad Right"] = true},
        [8]  = {["D-Pad Right"] = true},
        [16] = {["D-Pad Right"] = true},
        [24] = {["X"] = true},
    },
    [OPPONENT.villager1] = {
        [0]  = {["D-Pad Right"] = true},
        [8]  = {["D-Pad Right"] = true},
        [16] = {["D-Pad Right"] = true},
        [24] = {["D-Pad Right"]  = true},
        [32] = {["X"] = true},
    },
    [OPPONENT.villager2] = {
        [0]  = {["D-Pad Down"] = true},
        [8] = {["X"] = true},
    },
    [OPPONENT.villager3] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Right"] = true},
        [16] = {["X"] = true},
    },
    [OPPONENT.seto] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Right"] = true},
        [16] = {["D-Pad Right"] = true},
        [24] = {["X"] = true},
    },
    [OPPONENT.heishin] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Right"] = true},
        [16] = {["D-Pad Right"] = true},
        [24] = {["D-Pad Right"]  = true},
        [32] = {["X"] = true},
    },
    [OPPONENT.rex_raptor] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Right"] = true},
        [16] = {["D-Pad Right"] = true},
        [24] = {["D-Pad Right"]  = true},
        [32] = {["D-Pad Right"]  = true},
        [40] = {["X"] = true},
    },
    [OPPONENT.weevil_underwood] = {
        [0]  = {["D-Pad Down"] = true},
        [8] = {["D-Pad Down"] = true},
        [16] = {["X"] = true},
    },
    [OPPONENT.mai_valentine] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Right"] = true},
        [24] = {["X"] = true},
    },
    [OPPONENT.bandit_keith] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Right"] = true},
        [24] = {["D-Pad Right"]  = true},
        [32] = {["X"] = true},
    },
    [OPPONENT.shadi] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Right"] = true},
        [24] = {["D-Pad Right"]  = true},
        [32] = {["D-Pad Right"]  = true},
        [40] = {["X"] = true},
    },
    [OPPONENT.yami_bakura] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Right"] = true},
        [24] = {["D-Pad Right"]  = true},
        [32] = {["D-Pad Right"]  = true},
        [40] = {["D-Pad Right"]  = true},
        [48] = {["X"] = true},
    },
    [OPPONENT.pegasus] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Down"] = true},
        [24] = {["X"] = true},
    },
    [OPPONENT.isis] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Down"] = true},
        [24] = {["D-Pad Right"]  = true},
        [32] = {["X"] = true},
    },
    [OPPONENT.kaiba] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Down"] = true},
        [24] = {["D-Pad Right"]  = true},
        [32] = {["D-Pad Right"]  = true},
        [40] = {["X"] = true},
    },
    [OPPONENT.mage_soldier] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Down"] = true},
        [24] = {["D-Pad Right"]  = true},
        [32] = {["D-Pad Right"]  = true},
        [40] = {["D-Pad Right"]  = true},
        [48] = {["X"] = true},
    },
    [OPPONENT.jono_2nd] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Down"] = true},
        [24] = {["D-Pad Right"]  = true},
        [32] = {["D-Pad Right"]  = true},   
        [40] = {["D-Pad Right"]  = true},
        [48] = {["D-Pad Right"]  = true},
        [56] = {["X"] = true},
    },
    [OPPONENT.teana_2nd] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Down"] = true},
        [24] = {["D-Pad Down"]  = true},
        [32] = {["X"] = true},
    },
    [OPPONENT.meadow_mage] = {
        [0]  = {["D-Pad Down"] = true},
        [8]  = {["D-Pad Down"] = true},
        [16] = {["D-Pad Down"] = true},
        [24] = {["D-Pad Down"]  = true},
        [32] = {["D-Pad Down"]  = true},
        [40] = {["D-Pad Right"]  = true},
        [48] = {["D-Pad Right"]  = true},
        [56] = {["D-Pad Right"]  = true},
        [64] = {["D-Pad Right"]  = true},
        [72] = {["X"] = true},
    },
}

-- start main menu, from title
local function start_main_menu()
    -- press Start to skip opening cutscene again
    if seed_index - SEED_INDEX_START.start_main_menu == 0 then
        joypad.set({Start = true}, 1)
    end
    -- press Start to go to main menu
    if seed_index - SEED_INDEX_START.start_main_menu == 50 then
        joypad.set({Start = true}, 1)
        event_triggered.start_main_menu = true
    end
end

-- load save
local function load_save()
    -- select "LOAD" option
    if seed_index - SEED_INDEX_START.load_save == 0 then
        joypad.set({["D-Pad Down"] = true}, 1)
    end
    -- press X to confirm load
    if seed_index - SEED_INDEX_START.load_save == 1 then
        joypad.set({X = true}, 1)
    end
    -- press X to confirm load again
    if seed_index - SEED_INDEX_START.load_save == 20 then
        joypad.set({X = true}, 1)
    end
    -- press X to confirm load success
    if seed_index - SEED_INDEX_START.load_save == 151 then
        joypad.set({X = true}, 1)
        event_triggered.load_save = true
    end
end

-- free duel
local function free_duel()
    -- select "FREE DUEL" option
    if seed_index - SEED_INDEX_START.free_duel == 0 then
        joypad.set({["D-Pad Down"] = true}, 1)
    end
    -- press X to confirm free duel
    if seed_index - SEED_INDEX_START.free_duel == 1 then
        joypad.set({X = true}, 1)
    end
    -- press X to confirm select opponent
    if seed_index - SEED_INDEX_START.free_duel == 20 then
        joypad.set({X = true}, 1)
        event_triggered.free_duel = true
    end
end

-- define opponent input mapping for different opponents
local function opponent_handler(opponent_name, target_seed_index)
    -- calculate input offset based on target seed index
    local input_offset = seed_index - SEED_INDEX_START.opponent_select

    -- define input mapping for opponent selection
    local input_map = OPPONENT_INPUT_MAP[opponent_name]
 
    -- check if the current input offset has a corresponding joypad input
    local joypad_input = input_map[input_offset]
    if joypad_input then
        joypad.set(joypad_input, 1)
    end

    -- confirm selection trigger
    if seed_index + seed_index_offset == target_seed_index then
        joypad.set({["○"] = true}, 1)
        event_triggered.opponent_select = true
    end
end

-- opponent select
local function opponent_select(opponent_name, target_seed_index)
    opponent_handler(opponent_name, target_seed_index)
end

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

-- handle user action
local function user_action()
    -- start main menu
    if not event_triggered.start_main_menu then
        start_main_menu()
    end
    -- load save
    if not event_triggered.load_save then
        load_save()
    end
    -- free duel
    if not event_triggered.free_duel then
        free_duel()
    end
    -- MBD (Easy)
    if not event_triggered.opponent_select then
        opponent_select(OPPONENT.heishin, 369)
    end
    -- -- BDJK (Unknown)
    -- if not event_triggered.opponent_select then
    --     opponent_select(OPPONENT.heishin, 372)
    -- end
end

-- main loop function
local function main_loop()
    -- update seed index and display seed info
    update_seed_index()
    display_seed_info()

    -- handle user action
    user_action()

    -- advance to next frame
    emu.frameadvance()
end

-- main loop
while true do
    main_loop()
end
