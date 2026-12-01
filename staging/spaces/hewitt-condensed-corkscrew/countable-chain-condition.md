---
value: false
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.not_countableChainCondition
---
In the original corkscrew choose disjoint open neighbourhoods of the
two ends and an isolated point $p$ in the central quadrant outside both.
For each $i<\omega_1$ use the copy of $p$ in $T_i$ as a singleton seed.
[Expand](results/neighbourhoods.md) it using the same two end
neighbourhoods in every copy. This gives a nonempty open set $O_i$.

A point reached in an expansion is either its seed or a point added
from one of the two end neighbourhoods in its own copy. Those two
neighbourhoods are disjoint and exclude $p$, so an added point has a
unique preceding attached point, and no seed is an added point. If
two expansions contain the same point, following its finite chain of
preceding points back to the seed shows that the seeds coincide.
Hence the $O_i$ are pairwise disjoint. $\blacksquare$
