---
value: false
status: lean
lean: TopologyByExample.UniformSpikes.noncompact
lean_proof: >-
  TopologyByExample.UniformSpikes.noncompact (ℝ × Bool) false
---
The points away from the poles on any one arm form an open set,
detected by a nonzero value at the corresponding coordinate.
Every compact set missing all poles therefore meets only finitely
many arms.

At any pole, every neighbourhood contains all points at heights
sufficiently close to its height, since $w$ tends to zero there.
A compact neighbourhood would contain a whole intermediate level.
That level is closed and hence would be compact, though it meets
every arm. Thus the poles have no compact neighbourhoods. Every
other point has its own arm as a compact neighbourhood. $\blacksquare$
