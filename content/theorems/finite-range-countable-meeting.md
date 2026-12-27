---
name: Disjoint families meeting the principal evaluations
kind: general
concerns:
  properties: [collectionwise-hausdorff]
  spaces: [finite-range-evaluations]
status: lean
lean: TopologyByExample.BingFunctions.countable_meeting
---
## Statement

For any $A$, a pairwise disjoint indexed family of open sets in
the [finite-range function space](../spaces/finite-range-evaluations/index.md)
$X_A$, each containing some principal evaluation, has countable
index set.

## Proof

Choose one evaluation and a tube about it inside each open set.
Group the indices by the number of coordinates restricted by the
tube. In any infinite group the
[bounded binary specifications](infinite-compatible-binary-specifications.md)
given by the corresponding evaluations on these coordinates admit
a common extension for infinitely many indices. That extension is
a binary function, hence belongs to $X_A$ and lies in all those
tubes. Disjointness forces every group to be finite. $\blacksquare$
