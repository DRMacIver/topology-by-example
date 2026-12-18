---
name: 'A homogeneous space needs only one chart dimension'
kind: implication
hypotheses: [locally-euclidean-half-space, homogeneous]
conclusion: locally-n-euclidean
status: lean
lean: TopologyByExample.LocalModels.Variable.fixed_of_homogeneous
cross_ids:
  pi-base: [T000537]
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space locally modelled
on Euclidean half-spaces is [locally $n$-Euclidean](../properties/locally-n-euclidean.md)
for some fixed $n$.

## Proof

If the space is empty, any dimension works. Otherwise take a chart of
dimension $n$. In dimension zero this is already a Euclidean chart. In
positive dimension the chart image is a nonempty open subset of
$\mathbb R^{n-1}\times[0,\infty)$, so it contains a point with positive
last coordinate. Restricting to the part with positive last coordinate
gives an ordinary Euclidean chart at the corresponding point of the space.

By homogeneity a homeomorphism carries this point to any prescribed point.
Transporting the chart along it gives a Euclidean chart of the same
dimension there. $\blacksquare$
