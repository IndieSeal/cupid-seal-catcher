local res = require('scripts.resources')
local unimath = require('scripts.unimath')
local cupid = require('cupid')
local fish = require('scripts.fishing-minigame.catch-fish')

local bar = {}
local catchArea = {}
local bgArea = {}

local MAX_BAR_HEIGHT = 500

local GRAVITY = 200
local MAX_FALL_VELOCITY = 400

function bar.start(fishType)
  bgArea.x = 700
  bgArea.y = 50
  bgArea.w = 80
  bgArea.h = MAX_BAR_HEIGHT

  catchArea.w = bgArea.w
  catchArea.h = fishType.bar_difficulty * MAX_BAR_HEIGHT
  catchArea.x = bgArea.x
  catchArea.y = bgArea.h + bgArea.y - catchArea.h

  catchArea.vy = 0
end

function bar.load()
  bar.start(fish.getRandom('rod_1'))
end

function getMinY() return bgArea.y end
function getMaxY(item) return getMinY() + bgArea.h - item.h end

function bar.update(dt)
  local minY = getMinY()
  local maxY = getMaxY(catchArea)

  local grav = GRAVITY
  if cupid.input.down('hold') then grav = -grav end

  catchArea.vy = math.min(catchArea.vy + (grav * dt), MAX_FALL_VELOCITY)
  catchArea.y = unimath.clamp(catchArea.y + (catchArea.vy * dt), minY, maxY)

  if catchArea.y == minY then catchArea.vy = 0 end
  if catchArea.y == maxY then
    if catchArea.vy < 150 then catchArea.vy = 0 -- Stop
    else catchArea.vy = -catchArea.vy * 0.5 end -- Bounce off
  end
end

function bar.draw()
  -- Draw bg
  love.graphics.setColor(1,0,0)
  res.rectangle('fill', bgArea)

  -- Draw area
  love.graphics.setColor(0,1,0)
  res.rectangle('fill', catchArea)
end

return bar
