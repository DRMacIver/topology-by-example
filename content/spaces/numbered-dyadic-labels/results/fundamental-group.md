---
name: The group of the repeated orbits
status: lean
lean: TopologyByExample.NumberedDyadic.fundamentalGroup
order: 1
---
## Statement

The fundamental group at each point is isomorphic to the
[fundamental group of the dyadic double](../../dyadic-double/index.md) $W$.

## Proof

The [homotopy equivalence](../aspherical.md) reduces the calculation
to $B$. Its covering space is path connected and simply connected
since inclusions of compact subsets contract. The action of $W$
is free and transitive on each fibre, so the
[endpoint of a lifted loop](../../shift-labels/results/fundamental-group.md)
gives the required isomorphism. $\blacksquare$
