---
name: 'Connected spaces with half-space charts have a common dimension'
kind: implication
hypotheses: [locally-euclidean-half-space, connected]
conclusion: locally-n-euclidean-half-space
status: lean
lean: TopologyByExample.LocalModels.fixedConnectedBoundary
cross_ids:
  pi-base: [T000842]
---
## Statement

If a connected space is locally modelled on Euclidean half-spaces, the chart dimension may be chosen constant.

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

Take two overlapping half-space charts. Their overlap contains a
nonempty open subset in the interior of the first chart, since the
interior is dense in a half-space. Shrinking again, we can arrange
the same for the second chart. In dimension zero the whole chart
already has Euclidean coordinates. The preceding argument now shows
that the dimensions agree. Thus the unions of chart domains of each
dimension are pairwise disjoint open sets covering the space. By
connectedness one dimension suffices, taking zero in the empty case.
$\blacksquare$
