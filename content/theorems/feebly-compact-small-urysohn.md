---
name: 'Feebly compact Urysohn spaces below the continuum'
kind: general
concerns:
  properties: [urysohn, scattered, cardinality-less-than-c]
status: lean
lean: TopologyByExample.SmallPseudocompact.scattered_of_feeble
---
## Statement

A [Urysohn](../properties/urysohn.md) space of cardinality
below $\mathfrak c$ is [scattered](../properties/scattered.md)
if it is feebly compact. Here feeble compactness means that every
sequence of nonempty open sets has a point each of whose
neighbourhoods meets infinitely many terms.

## Proof

Suppose there is a nonempty subset $S$ with no isolated point.
Index open sets by the finite binary sequences, with
$U_\varnothing=X$. Given $U_s$ meeting $S$, take two distinct
points in $U_s\cap S$. Separate them by open sets with disjoint
closures and intersect those sets with $U_s$ to give the two children.

Along each infinite binary sequence the open sets decrease, so a
cluster point given by feeble compactness belongs to all their closures.
Two distinct sequences have different cluster points because
the closures are disjoint at their first split.
Thus there are at least $\mathfrak c$ points. $\blacksquare$
