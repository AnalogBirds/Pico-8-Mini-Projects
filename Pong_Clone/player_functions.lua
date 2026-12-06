--use mid to make a slowdown mechanic to make it more glidey

function player_move(p)
    if btn(2) then
        p.dy = -2
    elseif btn(3) then
        p.dy = 2
    else
        if abs(p.dy) >= 0.1 then
            p.dy = mid(-2, 2, p.dy)
            if p.dy > 0 then
                p.dy -= 0.1
            elseif p.dy < 0 then
                p.dy += 0.1
            else   
                p.dy = 0
            end
        else
            p.dy = 0
        end
    end

    p.y += p.dy

    if p.y <= 0 then
        p.y = 0
        p.dy = 0
    end

    if p.y + p.h >= 127 then
        p.y = 127 - p.h
        p.dy = 0
    end
end


function ai_move(p)
    local center_y = p.y + p.h/2
    local target = ball.y + ai_offset
    
    if ball.dx > 0 then
        if target > center_y then
            p.dy = 2
        elseif target < center_y then
            p.dy = -2
        else   
            p.dy = 0
        end
    else

        p.dy = mid(-1, 1, (64 - center_y) * 0.1)
    end
    
    p.y += p.dy
    
    if p.y <= 0 then
        p.y = 0
        p.dy = 0
    end
    
    if p.y + p.h >= 127 then
        p.y = 127 - p.h
        p.dy = 0
    end
end