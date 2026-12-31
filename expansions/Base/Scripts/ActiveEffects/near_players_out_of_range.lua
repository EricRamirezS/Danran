-- While its holder is in play: players at params.distance (default 1) from the holder are not in range for them
-- while params.minOthers (default 2) or more other players are still in the game. The holder may still reach them
-- by going around the table: they are in range when the holder's range covers the distance the other way round.
-- Under a fixed distance there is no other way round. Ignoring range is not affected (this only decides "in range").

if tctx:kind() == 'reach' and tctx:source() == ctx:actor()
    and tctx:distance() == params:int('distance', 1)
    and #ctx:active_players() - 1 >= params:int('minOthers', 2) then
  tctx:set_in_range(not tctx:distance_is_fixed() and tctx:distance_the_other_way() <= tctx:range())
end
