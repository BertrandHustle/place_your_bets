Blackjack = {
    dealer_hand = {}
    dealer_total = 0
    player_hand = {}
    player_total = 0
    deck = {}
    win = nil
}

gs_x = 128
gs_y = 128

function Blackjack:init()
    Blackjack.deck = Card:create_deck()
end

function Blackjack:place_bet()
    bj_square.current_bet += 10
    bj_square.timer = bj_square.time_limit
    player.money -= 10
end

function Blackjack:hit(hand)
    card = rnd(Blackjack.deck)
    add(hand, card)
    del(deck, card)
    player_total += card.value
    if player_total > 21 do
        print('LOSE', gs_x, gs_y)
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

bet_button = Button:new(Blackjack.place_bet, 15, gs_x+54, gs_y+18)
hit_button = Button:new(Blackjack.hit(Blackjack.player_hand), 14, gs_x+54, gs_y+28)
stay_button = Button:new(Blackjack.stay, 14, gs_x+54, gs_y+28)

bj_square = GameSquare:new({bet_button, spin_button}, 1, 1, 64, Slots.reels, gs_x, gs_y, 'slots', 60)