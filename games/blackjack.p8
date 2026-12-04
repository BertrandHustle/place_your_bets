Blackjack = {
    dealer_hand = {},
    dealer_total = 0,
    player_hand = {},
    player_total = 0,
    deck = {},
    win = nil
}

bgs_x = 64
bgs_y = 64

function Blackjack:render()
    x_offset = 8
    for _, card in pairs(dealer_hand) do
        card:render(bgs_x + x_offset, bgs_y + 8)
    end
    x_offset = 8
    for _, card in pairs(player_hand) do
        card:render(bgs_x + x_offset, bgs_y + 24)
    end
end

function Blackjack:init()
    pq(bgs_x)
    bet_button = Button:new(Blackjack.place_bet, 15, bgs_x+12, bgs_y+48)
    hit_button = Button:new(Blackjack.hit, 14, bgs_x+24, bgs_y+48)
    stay_button = Button:new(Blackjack.stay, 14, bgs_x+36, bgs_y+48)

    buttons = {bet_button, hit_button, stay_button}

    Blackjack.deck = Card:create_deck()
    bj_square = GameSquare:new(buttons, 2, 1, 64, {}, bgs_x, bgs_y, 'blackjack', 60)
    return bj_square
end

function Blackjack:place_bet()
    bj_square.current_bet += 10
    bj_square.timer = bj_square.time_limit
    player.money -= 10
end

function Blackjack:hit(hand)
    card = rnd(Blackjack.deck)
    player_total += card.value
    add(hand, card)
    del(Blackjack.deck, card)
    if player_total > 21 do
        sfx(2)
    end
end

function Blackjack:dealer_turn()
    total = Blackjack:score_hand(Blackjack.dealer_hand)
    if total < 17 then
        Blackjack:hit(Blackjack.dealer_hand)
    end
end

function Blackjack:stay()
    dealer_total = Blackjack:score_hand(Blackjack.dealer_hand)
    player_total = Blackjack:score_hand(Blackjack.player_hand)
end

function Blackjack:score_hand(hand)
    total = 0
    for _, card in hand do
        total += card.value
    end
    return total
end
