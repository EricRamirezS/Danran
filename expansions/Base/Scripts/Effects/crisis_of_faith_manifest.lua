-- Crisis of Faith (Autumn incident) — on-manifest effect.
--
-- Registered by convention as the effect id "base.crisis_of_faith_manifest" (pack namespace + file name);
-- the card references that id. Pure Lua effect logic — the registration lives in the loader.
--
-- Every player except the Heroine flips the top of the deck, in turn order, until someone flips an Autumn.
-- The engine owns the mechanics (flip -> discard, reshuffle on empty); this only orchestrates: round-robin
-- among the participants, and stop if the deck empties twice (loop guard). The Autumn-flipper swaps Role
-- cards with the Heroine and gains 1 life. Then the incident resolves itself.

local heroine = ctx:setup_role_holder()

local participants = {}
if heroine ~= nil then
  for _, p in ipairs(ctx:active_players()) do
    if p ~= heroine then participants[#participants + 1] = p end
  end
end

local flipper = nil
if heroine ~= nil and #participants > 0 then
  local turn, empties = 0, 0
  while flipper == nil do
    local who = participants[(turn % #participants) + 1]
    local id = mut:flip_top("MainDeck", who)
    if id == nil then
      empties = empties + 1
      if empties >= 2 then break end   -- deck emptied twice: stop looking
      mut:reshuffle("MainDeck")
    else
      turn = turn + 1
      if ctx:card_season(id) == "Autumn" then flipper = who end
    end
  end
end

if flipper ~= nil then
  mut:effect("core.swaprole", { target = flipper, with = heroine })  -- role cards + reveal state swap; life reconciled
  mut:effect("core.gainlife", { target = flipper, amount = 1 })      -- only the new Heroine gains 1 (capped at new max)
end

mut:effect("core.resolveincident", {})   -- self-resolves on the turn it comes out
