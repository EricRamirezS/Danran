-- While in play, every distance between two players is params.distance, ignoring every other distance
-- modifier (an override replaces the measured distance outright).

if tctx:kind() == 'distance' then
  tctx:set_override_distance(params:int('distance'))
end
