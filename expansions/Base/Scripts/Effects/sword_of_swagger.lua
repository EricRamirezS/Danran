-- "Sword of Swagger" (Hinanawi Tenshi) — the duel half of the spell.
--
-- Registered by convention as the effect id "base.sword_of_swagger" (pack namespace + file name).
--
-- Starting with the chosen player, the caster and the chosen player take turns discarding a Danmaku card until
-- one of them passes; that player loses 1 life (not an attack). Each turn is Core's discard-or-else choice
-- (core.conditional with core.discard_card_of_type): discarding hands the next turn to the other duelist by
-- invoking this effect again with the two swapped; passing, or holding no Danmaku, loses the life. The engine
-- drives every choice; this only says whose turn it is.
--
-- First call: the declared target discards first, against the caster. Later calls carry both in params.

local turn = params:has("turn") and params:string("turn") or ctx:target()
local other = params:has("other") and params:string("other") or ctx:actor()

mut:effect("core.conditional", {
  target = turn,
  condition = "core.discard_card_of_type",
  type = "Danmaku",
  prompts = { choice = "spell.base.tenshi.prompt.discard" },
  ["then"] = { { effectType = "base.sword_of_swagger", params = { turn = other, other = turn } } },
  ["else"] = { { effectType = "core.selfdamage", params = { amount = "1" } } },
})
