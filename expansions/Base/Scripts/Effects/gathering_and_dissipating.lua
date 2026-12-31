-- Until the activating player's next turn, all players use the declared number (Core's number question,
-- answered into the slot "distance") as the distance to each other. The rule itself is the active effect
-- "base.fixed_distance"; a newer one, put in play later, is applied after this one and so overwrites it.

mut:add_active_effect('base.fixed_distance', { distance = declaration.counts.distance }, 'UntilControllerTurn')
