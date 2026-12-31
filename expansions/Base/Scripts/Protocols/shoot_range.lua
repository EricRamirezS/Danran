-- Shoot: "You may discard Danmaku cards to give this attack +1 Range for each card discarded."
--
-- Registered by convention as the protocol of the effect id "base.shoot_range" (pack namespace + file name); Shoot
-- lists that effect before its attack, so this runs as Shoot is declared.
--
-- The target comes first: every other player the attacker could reach with the Danmaku cards in hand (Shoot
-- itself aside), each saying how many cards reaching them takes. Then, one card per missing point of range, a Danmaku card from hand picked as a cost (paid as
-- Shoot is played). The play then carries the bonus as its own Range bend, so the attack reaches its target.

local me = ctx:actor()
local shoot = declaration.card
local answers = declaration.answers

-- The Danmaku cards in hand that could pay, minus the ones already picked.
local function danmaku(picked)
  local pool = {}
  local hand = ctx:hand(me)
  for i = 1, #hand do
    local card = hand[i]
    local id = tostring(math.floor(card))
    if id ~= shoot and not picked[id] then
      local types = ctx:card_types(card)
      for j = 1, #types do
        if types[j] == "Danmaku" then pool[#pool + 1] = card; break end
      end
    end
  end
  return pool
end

-- How many points of range are missing to reach a player, up to a limit; nil when they are farther.
local function gap_to(player, limit)
  for n = 0, limit do
    if ctx:in_range(me, player, n) then return n end
  end
  return nil
end

if answers.target == nil then
  local reach = #danmaku({})
  local candidates = {}
  local players = ctx:active_players()
  for i = 1, #players do
    local p = players[i]
    if p ~= me and ctx:can_target(p, tonumber(shoot)) then
      local missing = gap_to(p, reach)
      if missing then candidates[#candidates + 1] = { value = p, cost = { card = missing } } end
    end
  end
  if #candidates == 0 then return cancel() end
  return request.select_player{ slot = "target", candidates = candidates, min = 1, max = 1,
    prompt = "card.base.shoot.prompt.target" }
end

local target = answers.target
local gap = gap_to(target, #danmaku({}))
if gap == nil then return cancel() end

local picked = {}
for i = 1, gap do
  local slot = "range" .. i
  if answers[slot] == nil then
    return request.select_cards{ slot = slot, pool = danmaku(picked), min = 1, max = 1, cost = true,
      prompt = "card.base.shoot.prompt.discard" }
  end
  picked[answers[slot]] = true
end

return done{ target = target, bends = { Range = gap } }
