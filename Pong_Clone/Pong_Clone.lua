--add two player mode

function _init()
    test = 0
    start_dy = {-2,-1,1,2}
    ai_offset = rnd(10)-5
    play = false
    red = {
        x = 2,
        y = 53,
        w = 4,
        h = 20,
        c = 8,
        dy = 0,
        score = 0,
    }

    blue = {
        x = 122,
        y = 53,
        w = 4,
        h = 20,
        c = 12,
        dy = 0,
        score = 0,
    }

    ball = {
        x = 64,
        y = 64,
        r = 2,
        c = 7,
        dx = 2,
        dy = rnd(start_dy),
    }

end

function _update()
    if play==true then
        player_move(red)
        ai_move(blue)
        ball_move()
        ball_score()
    elseif play == false then
        if btnp() > 0 then
            play = true
        end
    end
end

function _draw()
    cls()
    print(red.score, 2, 2, red.c)
    print(blue.score, 120, 2, blue.c)
    rectfill(red.x,red.y,red.x+red.w,red.y+red.h,red.c)
    rectfill(blue.x,blue.y,blue.x+blue.w,blue.y+blue.h,blue.c)
    circfill(ball.x,ball.y,ball.r,ball.c)
end