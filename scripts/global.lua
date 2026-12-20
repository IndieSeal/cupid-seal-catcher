local global = {
  time=0, deltaTime=0
}

function global.update(dt)
  global.deltaTime = dt
  global.time = global.time + global.deltaTime
end

return global
