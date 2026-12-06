local cupid = require("cupid")

function love.load()
  -- Runs once when the game starts.
  g = 10
  x, y = 400, 300
  v_x, v_y = 0, 0

  rect_x, rect_y, rect_w, rect_h = 200, 400, 400, 50

  -- States
  is_on_floor = false


  sprite = love.graphics.newImage("sprites/sprite.png")
  sprite:setFilter("nearest", "nearest") -- keeps the pixels sharp when the image is scaled
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  local speed = 200
  local jump_force = 500
  if cupid.input.down("left") then
    v_x = -speed * dt
  elseif cupid.input.down("right") then
    v_x = speed * dt
  else
    v_x = 0
  end


  if cupid.input.pressed("jump") and is_on_floor then v_y = -jump_force * dt end

  -- Does gravity
  if not is_on_floor then
    v_y = v_y + g * dt
  elseif v_y > 0 then
    v_y = 0
  end

  x = x + v_x
  y = y + v_y

  if cupid.rectsOverlap(x - 32, y - 32, 64, 64, rect_x, rect_y, rect_w, rect_h) and x + 32 > rect_x and x - 32 < rect_x + rect_w then
    is_on_floor = true
  else
    is_on_floor = false
  end

  cupid.update(dt)
end

function love.draw()
  -- Runs every frame after update. Draw everything here.

  -- in love.draw():
  love.graphics.draw(sprite, x - 32, y - 32, 0, 4, 4) -- x, y, rotation, scale x, scale y

  love.graphics.rectangle("fill", rect_x, rect_y, rect_w, rect_h)

  love.graphics.setColor(1, 1, 1)
  love.graphics.print("Use the arrow keys to move", 10, 10)
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
