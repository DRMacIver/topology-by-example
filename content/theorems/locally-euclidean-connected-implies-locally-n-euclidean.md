---
name: 'Connected locally Euclidean spaces have a common dimension'
kind: implication
hypotheses: [locally-euclidean, connected]
conclusion: locally-n-euclidean
status: lean
lean: TopologyByExample.LocalModels.fixedConnected
cross_ids:
  pi-base: [T000536]
---
## Statement

Every connected locally Euclidean space is locally Euclidean of a fixed dimension.

## Proof

First, nonempty open subsets of $\mathbb R^m$ and $\mathbb R^n$
can be homeomorphic only if $m=n$. To see this, take products with
$\mathbb R^2$ so that both dimensions are at least two. Around a pair
of corresponding points choose a small ball in the target, then a
sphere centred at the source point mapping inside this ball. The map
from the sphere into the punctured ball has a continuous left inverse,
given by the inverse homeomorphism followed by radial projection.
Thus the sphere's top homology injects into the homology of the
punctured ball in that degree. With integer coefficients the former
is $\mathbb Z$, while the latter vanishes unless the dimensions agree,
since the punctured ball retracts by deformation onto a sphere.

Overlapping charts therefore have equal dimensions. For each
dimension the union of its chart domains is open, and these unions
are pairwise disjoint. Connectedness leaves at most one nonempty
union, so one dimension suffices. In the empty space take zero.
$\blacksquare$
