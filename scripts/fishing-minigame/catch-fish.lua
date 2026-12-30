-- Common, Uncommon, Rare, Epic, Legendary, Mythic
local fishes = {
  types = {
    -- Fish 1
    {
      name='Jeremy',
      rarity_id='common',

      bar_difficulty=0.6,
      speed = 90,
      positionDelay = 2,

      alteration = 0,
    },
    -- Fish 2
    {
      name='Spoily',
      rarity_id='common',

      bar_difficulty=0.52,
      speed = 100,
      positionDelay = 2.1,

      alteration = 25,
      alterationDelay = 0.5,
    },
    -- Fish 3
    {
      name='Kleelo',
      rarity_id='uncommon',

      bar_difficulty=0.37,
      speed = 95,
      positionDelay = 1.6,

      alteration = 40,
      alterationDelay = 0.5,
    },
    -- Fish 4
    {
      name='Bobby',
      rarity_id='rare',

      bar_difficulty=0.33,
      speed = 120,
      positionDelay = 1.2,

      alteration = 100,
      alterationDelay = 1,
    },
    -- Fish 5
    {
      name='Goldy',
      rarity_id='rare',

      bar_difficulty=0.15,
      speed = 145,
      positionDelay = 1,

      alteration = 50,
      alterationDelay = 0.5,
    }
  }
}

local rod_types = {
  {
    id='rod_1',
    name='Common Rod',
    description='Catch some very normal fish!',
    chances = {
      {
        id='common',
        rarity=0.80
      },
      {
        id='uncommon',
        rarity=0.15
      },
      {
        id='rare',
        rarity=0.05
      },
    }
  }
}

function fishes.getRandom(rodId)
  print("------------ Trying to get random fih ------------")

  local finalRod = nil
  for _, rod in ipairs(rod_types) do
    if rod.id == rodId then
      finalRod = rod
      break
    end
  end

  if finalRod == nil then
    print("No rod ID found for: " .. rodId)
    return
  end

  local randValue = love.math.random(0, 100)/100
  local curValue = 0
  for _, rarity in ipairs(finalRod.chances) do
    curValue = curValue + rarity.rarity
    print("Checking for rod's rarity chance: " .. curValue)
    if randValue <= curValue then
      print("GOT RARITY: " .. rarity.id)

      -- Get a fish from this category
      local finalFihs = {}
      for _, fih in ipairs(fishes.types) do
        if fih.rarity_id == rarity.id then table.insert(finalFihs, fih) end
      end

      if #finalFihs == 0 then
        print("Couldn't get fish of that rarity ID")
        return
      end

      local finalFih = finalFihs[love.math.random(1, #finalFihs)]
      print(" ")
      print("Fish name: " .. finalFih.name .. ", rarity: " .. finalFih.rarity_id)
      print("------------ Finished with the fih ------------")
      return finalFih
    end
  end
end

return fishes
