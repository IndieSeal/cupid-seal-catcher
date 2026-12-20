local cupid = require('cupid')
local unimath = require('scripts.unimath')
local res = require('scripts.resources')
local catch_bar = require('scripts.fishing-minigame.catch-bar')

function love.load()
  -- Runs once when the game starts.
  x, y = 400, 300
  cupid.input.bind('hold', { 'space', 'mouse:1' })

  catch_bar.load()
end

function love.update(dt)
  cupid.update(dt)
  catch_bar.update(dt)
end

function love.draw()
  catch_bar.draw()
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
