local res = require('scripts.resources')
local unimath = require('scripts.unimath')
local cupid = require('cupid')
local fish = require('scripts.fishing-minigame.catch-fish')

local bar = {}
local catchArea = {}
local bgArea = {}

local MAX_BAR_HEIGHT = 500
local MAX_CATCH_HEIGHT = 300

local GRAVITY = 200
local MAX_FALL_VELOCITY = 400

local fih = {}
local fihCatchDelay = 5
local fihCatchTimer = 0

function bar.start(fishType)
  fih = fishType
  fih.targetY = 0
  fih.moveTimer = 0
  fihCatchTimer = 0

  fih.alterationTimer = 0

  bgArea.x = 700
  bgArea.y = 50
  bgArea.w = 50
  bgArea.h = MAX_BAR_HEIGHT

  catchArea.w = bgArea.w
  catchArea.h = fih.bar_difficulty * MAX_CATCH_HEIGHT
  catchArea.x = bgArea.x
  catchArea.y = bgArea.h + bgArea.y - catchArea.h

  catchArea.vy = 0

  fih.w = catchArea.w/2
  fih.h = catchArea.w/2
  fih.x = catchArea.x + fih.w/2
  fih.y = catchArea.y
end

function bar.load()
  bar.start(fish.getRandom('rod_1'))
end

function getMinY() return bgArea.y end
function getMaxY(item) return getMinY() + bgArea.h - item.h end

function bar.update(dt)
  if fih == nil then return end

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

  fih.moveTimer = fih.moveTimer - dt
  if fih.moveTimer <= 0 then
    fih.targetY = love.math.random(getMinY(), getMaxY(fih))
    fih.moveTimer = fih.positionDelay
  end

  fih.alterationTimer = fih.alterationTimer - dt
  if fih.alterationTimer <= 0 then
    fih.alterationTimer = love.math.random(0, fih.alterationDelay)
    fih.targetY = unimath.clamp(fih.targetY + love.math.random(-fih.alteration, fih.alteration), getMinY(), getMaxY(fih))
  end

  fih.y = unimath.moveTowards1D(fih.y, fih.targetY, fih.speed * dt)

  -- I don't want them staying still hehe (50/50 chance)
  if fih.y == fih.targetY and math.random() > 0.5 then fih.targetY = unimath.clamp(fih.targetY + love.math.random(-fih.alteration, fih.alteration), getMinY(), getMaxY(fih)) end

  if cupid.overlaps(catchArea, fih) then
    print('Touching the fih')
    fihCatchTimer = fihCatchTimer + dt
  else
    fihCatchTimer = fihCatchTimer - dt
  end
end

function bar.draw()
  -- Draw bg
  love.graphics.setColor(1,0,0)
  res.rectangle('fill', bgArea)

  -- Draw area
  love.graphics.setColor(0,1,0)
  res.rectangle('fill', catchArea)

  love.graphics.setColor(1,1,1)
  res.rectangle('fill', fih)
end

return bar
