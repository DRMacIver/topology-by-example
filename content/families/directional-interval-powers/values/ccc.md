---
property: countable-chain-condition
value: true
status: lean
lean: TopologyByExample.DirectionalInterval.ccc
lean_proof: 'TopologyByExample.DirectionalInterval.ccc ι'
---
Suppose there were $\aleph_1$ disjoint nonempty open sets.
Choose a basic cylinder in each. Their finite sets of restricted
coordinates together have cardinality at most $\aleph_1$. Project
onto this set of coordinates, adding one index if necessary.
The cylinders project to disjoint nonempty opens, since their
membership depends only on these coordinates. The subproduct
is [separable](../results/separability.md), as $\aleph_1\le\mathfrak c$.
A countable dense set in it cannot meet so many disjoint open sets. $\blacksquare$
