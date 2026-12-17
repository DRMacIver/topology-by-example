---
value: true
status: lean
lean: TopologyByExample.MarkedBranches.countableChainCondition
lean_proof: "TopologyByExample.MarkedBranches.countableChainCondition _ _"
---
## Proof

The ambient product is separable, since it has at most continuum many
separable factors. Fix a countable dense sequence in it. For each
nonempty open set choose a point and a basic box about it whose trace
lies inside the set. Record the finite set of restricted array positions,
the subset of those positions where the chosen point has value $q$,
and the index of an ambient sequence term in the box.

Two boxes with the same record have intersecting traces. Put $q$ in
the array wherever either chosen array has $q$. At remaining restricted
positions use the recorded term, and elsewhere use $p$. The width is
bounded by the sum of the original bounds plus the number of restricted
positions. At a branch use the recorded mark if either chosen point
has a nondefault mark, and use $p$ otherwise. This satisfies both boxes
and every active branch has all its entries equal to $q$. Thus pairwise
disjoint open sets require distinct records, of which there are only
countably many. $\blacksquare$
