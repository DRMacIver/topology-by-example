---
name: Countable subsets below the top edge
status: lean
lean: TopologyByExample.CohenModifiedPlank.countable_interior_clopen_discrete
---
## Statement

Every countable subset disjoint from the top edge is clopen and discrete.

## Proof

Its points are isolated, so the set is open and discrete. Its second
coordinates have a countable supremum below $\omega_1$. Every top-edge
point therefore has a tail rectangle avoiding the set. Each remaining
point outside the set has a disjoint singleton neighbourhood, proving
closedness. $\blacksquare$
