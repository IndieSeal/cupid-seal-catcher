local res = require('scripts.resources')
local unimath = require('scripts.unimath')
local cupid = require('cupid')

local bar = {
  catchArea = {}, bgArea = {}
}

local MAX_BAR_HEIGHT = 500

local GRAVITY = 200
local MAX_FALL_VELOCITY = 400

function bar.start(fishType)
  bar.bgArea.x = 700
  bar.bgArea.y = 50
  bar.bgArea.w = 80
  bar.bgArea.h = MAX_BAR_HEIGHT

  bar.catchArea.w = bar.bgArea.w
  bar.catchArea.h = fishType.difficulty * MAX_BAR_HEIGHT
  bar.catchArea.x = bar.bgArea.x
  bar.catchArea.y = bar.bgArea.h + bar.bgArea.y - bar.catchArea.h

  bar.catchArea.vy = 0
end

function bar.load()
  bar.start({ difficulty=0.4 })
end

function bar.update(dt)
  local minY = bar.bgArea.y
  local maxY = minY + bar.bgArea.h - bar.catchArea.h

  local grav = GRAVITY
  if cupid.input.down('hold') then grav = -grav end

    bar.catchArea.vy = math.min(bar.catchArea.vy + (grav * dt), MAX_FALL_VELOCITY)
    bar.catchArea.y = unimath.clamp(bar.catchArea.y + (bar.catchArea.vy * dt), minY, maxY)

  if bar.catchArea.y == maxY then
    if bar.catchArea.vy < 100 then
      bar.catchArea.vy = 0
    else
      -- Bounce off
      bar.catchArea.vy = -bar.catchArea.vy * 0.5
    end
  end

  if bar.catchArea.y == minY then
    bar.catchArea.vy = 0
  end
end

function bar.draw()
  -- Draw bg
  love.graphics.setColor(1,0,0)
  res.rectangle('fill', bar.bgArea)

  -- Draw area
  love.graphics.setColor(0,1,0)
  res.rectangle('fill', bar.catchArea)
end

return bar
