---
name: Countable Hausdorff Toronto spaces are discrete
kind: implication
hypotheses: [countable, t2, toronto]
conclusion: discrete
status: lean
lean: TopologyByExample.TorontoSpace.discrete_of_countable
---
## Statement

Every [countable](../properties/countable.md) [Hausdorff](../properties/t2.md)
[Toronto](../properties/toronto.md) space is [discrete](../properties/discrete.md).

## Proof

Finite Hausdorff spaces are discrete. In an infinite Hausdorff space we can find
infinitely many pairwise disjoint nonempty open sets. Indeed, start with the whole
space. Inside any infinite open set, separate two points by disjoint open sets.
If either is infinite, keep it for the next step and set the other aside. If both
are finite, set one aside and continue in its complement within the current open set,
which is again open and infinite.

Choose one point from each set put aside. This is a countably infinite discrete
subspace. In a countably infinite Toronto space it is homeomorphic to the whole
space. $\blacksquare$
