function ball_move()
    ball.y += ball.dy
    ball.x += ball.dx

    if ball.x + ball.r >= blue.x
    and ball.y - ball.r >= blue.y
    and ball.y + ball.r <= blue.y + blue.h then
        ball.x = blue.x - ball.r
        ball_bounce(blue)
    end

    if ball.x - ball.r <= red.x + red.w
    and ball.y - ball.r >= red.y
    and ball.y + ball.r <= red.y + red.h then
        ball.x = red.x + red.w + ball. r
        ball_bounce(red)
    end

    if ball.y >= 127 or ball.y <= 0 then
        ball.dy *= -1
        sfx(0)
    end

end

function ball_bounce(obj)
    local d = abs(ball.dy) + .1
    ball.dx *= -1

    if obj == red then
        ball.dx += 0.1
        ai_offset = rnd(10) - 5
    elseif obj == blue then
        ball.dx -= 0.1
    end

    if obj.dy > 0 then
        ball.dy = d
    elseif obj.dy < 0 then
        ball.dy = d * -1
    end
    sfx(1)
end

function ball_score()
    if ball.x <= 0 then
        blue.score += 1
        ball.x = 63
        ball.y = 63
        ball.dy = abs(rnd(start_dy))
        ball.dx = -1
        sfx(3)
    end

    if ball.x >= 127 then
        red.score += 1
        ball.x = 63
        ball.y = 63
        ball.dy = abs(rnd(start_dy)) * -1
        ball.dx = 1
        sfx(2)
    end

end

