---
value: false
status: lean
lean: TopologyByExample.EmbeddedArcs.circle
---
Suppose an embedded arc joins the two origins. Disjoint relative open
neighbourhoods of its endpoints lift to open neighbourhoods in the
space. The latter meet, so some point is missing from the arc. Its
projection is missing from the projected path, since the only point
of the circle with multiple preimages is the split point, and both
of its preimages lie on the arc.

Identify the circle minus the missing point with the real line.
Projection now gives a continuous real function on $[0,1]$ with
equal endpoint values. At any interior parameter $t$ the value
differs from the endpoint value, since the arc is injective. A
value strictly between these two must be attained on both sides of
$t$. It corresponds to an unsplit point, contradicting injectivity. $\blacksquare$
