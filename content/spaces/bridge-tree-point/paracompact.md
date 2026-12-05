---
value: true
status: lean
lean: TopologyByExample.BridgeProfiles.Point.paracompactSpace
---
## Proof

The one-point starting space is $T_1$, normal, and paracompact, and the bridge itself is regular
and hereditarily Lindelöf, hence paracompact. Given an open cover of the tree, cover the countable
closed set of marked points $a_n$ by countably many members of the cover and refine the cover
recursively by tree depth: at each depth $k$, separate the closed truncation of depth at most $k$
from the uncovered complement by normality, refine the cover locally finitely inside each bridge
at depth $k$, and extend the resulting open sets upward along tree descendants outside the
separation neighbourhood. Together with the countable cover of the marked points, these families
form a $\sigma$-locally finite open refinement in a regular space, so the tree is paracompact by
Michael’s theorem. $\blacksquare$
