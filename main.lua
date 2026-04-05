push = require 'push'

WINDOW_WIDTH = 1280
WINDOW_HEIGHT = 720

VIRTUAL_WIDTH = 432
VIRTUAL_HEIGHT = 243

LARGE_FONT_SIZE = 32
SMALL_FONT_SIZE = 8

function love.load()
    love.graphics.setDefaultFilter('nearest', 'nearest')
    
    largeFont = love.graphics.newFont('font.ttf', LARGE_FONT_SIZE)
    smallFont = love.graphics.newFont('font.ttf', SMALL_FONT_SIZE)
    
    player1Score = 0
    player2Score = 0
    
    push:setupScreen(VIRTUAL_WIDTH, VIRTUAL_HEIGHT, WINDOW_WIDTH, WINDOW_HEIGHT, {
        resizable = false,
        vsync = true,
        fullscreen = false
    })
end

function love.keypressed(key)
    if key == 'escape' then
        love.event.quit()
    end
end

function love.draw()
    push:apply('start')
    love.graphics.clear(45/255, 45/255, 52/255, 1)
    love.graphics.setFont(largeFont)
    -- love.graphics.printf('HELLO Pong!', 0, VIRTUAL_HEIGHT/2 - LARGE_FONT_SIZE/2, VIRTUAL_WIDTH, 'center')
    love.graphics.print(tostring(player1Score), VIRTUAL_WIDTH/2 - 50, VIRTUAL_HEIGHT/2 - 80)
    love.graphics.print(tostring(player2Score), VIRTUAL_WIDTH/2 + 30 , VIRTUAL_HEIGHT/2 - 80)
    
    -- Paddle 1
    love.graphics.rectangle('fill', 10, 10, 5, 20)
    
    -- Paddle 2
    love.graphics.rectangle('fill', VIRTUAL_WIDTH-15, VIRTUAL_HEIGHT-30, 5, 20)
    
    -- Ball
    love.graphics.rectangle('fill', VIRTUAL_WIDTH/2 - 2, VIRTUAL_HEIGHT/2 - 2, 4, 4)
    push:apply('end')
end
