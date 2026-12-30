local unimath = {}

function unimath.lerp(a, b, t)
  return a + (b - a) * t
end

function unimath.clampedLerp(a, b, t)
  t = math.max(0, math.min(1, t))
  return unimath.lerp(a, b, t)
end

function unimath.normalize(x, y)
  local length = math.sqrt(x*x + y*y)
  if length > 0 then return x/length, y/length end

  return 0, 0
end

function unimath.clamp(val, min, max)
    return math.max(min, math.min(max, val))
end

function unimath.moveTowards1D(current, target, delta)
   local diff = target - current;

    if math.abs(diff) <= delta then return target; end

    return current + unimath.sign(diff) * delta;
end

-- Really useful math for Love2D: https://love2d.org/wiki/General_math
function unimath.sign(n) return n>0 and 1 or n<0 and -1 or 0 end

return unimath
