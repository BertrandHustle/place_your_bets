suits = {'clubs', 'diamonds', 'hearts', 'spades'}
suit_mappings = {clubs=16, diamonds=17, hearts=18, spades=19}

Card = {
	highlighted = false,
    keep = false, 
    suit = '', 
    value = 0, 
    x = 0, 
    y = 0
}

function Card:new(suit, value)
	local obj = {suit=suit, value=value}
	return setmetatable(obj, {__index = self})
end

function Card:render(init_x, init_y)
	self.x = init_x
	self.y = init_y
	spr(suit_mappings[self.suit], self.x, self.y)
	spr(self.value, self.x, self.y*8)
	if self.highlighted then 
		highlight(suit_mappings[self.suit], self.x, self.y)
	end
end

function Card:create_deck()
	deck = {}
	for i=1, #suits do
		for j=1, 13 do
			local card = Card:new(suits[i], j)
            add(deck, card)
		end
	end
	return deck
end