---
value: true
status: lean
lean: TopologyByExample.FiveLetters.path_connected
lean_proof: "TopologyByExample.pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr (Or.inr TopologyByExample.FiveLetters.path_connected)"
---
A path representing a point of $U$ lifts from the constant path
to that point. The [surface is path connected](../octagon-of-pages/path-connected.md),
so two tuples of $Y$ can be joined by choosing paths in all ten
factors. Combining these paths with paths in $U$ and passing to
the quotient gives paths between any two points of $E$.
$\blacksquare$
