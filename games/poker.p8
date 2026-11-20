poker_accept_button = Button:new(nil, 'go', 20, 1, 20)
poker_accept_button:render()
poker_buttons = {poker_accept_button}
hand = {}
poker_board = {hand, poker_buttons} --contains all selectable elements

function draw_hand(init_x, init_y)
	for ix=1,5 do
		if not hand[ix] or hand[ix] and hand[ix].keep then
			local card = rnd(deck)
			card:render(init_x, init_y)
			add(hand, card, ix)
			init_x += 9
		end
	end
end

function render_buttons()
	for k, pb in pairs(poker_buttons) do
		pb:render()
	end
end

-- poker hands

function pair()
	vals = {}
	for _, card in pairs(hand) do 
		for _, val in vals do 
			
		end
	end
end