---
name: 'Connected Hausdorff spaces of fixed local Euclidean dimension are homogeneous'
kind: implication
hypotheses: [locally-n-euclidean, connected, t2]
conclusion: homogeneous
status: lean
lean: TopologyByExample.LocalModels.homogeneous
cross_ids:
  pi-base: [T000684]
---
## Statement

Every connected Hausdorff locally $n$-Euclidean space is homogeneous.

## Proof

Take a chart and a closed ball of radius $r>0$ about a point $p$
inside its range. For each $q$ in the open ball put $v=(q-p)/r$.
The map
$$
z\longmapsto z+\max\{r-\|z-p\|,0\}v
$$
moves $p$ to $q$ and fixes the exterior and boundary of the ball.
It is a homeomorphism of Euclidean space. Indeed the added term is
Lipschitz with constant $\|v\|<1$, so subtracting it from a prescribed
target gives a contraction with a unique fixed point. The reverse
triangle inequality gives a lower bound of $1-\|v\|$ for the ratio
of output to input distances, proving continuity of the inverse.

Transfer this homeomorphism through the chart and extend it by the
identity. This works in both directions since the closed ball pulls
back to a compact set, closed in the Hausdorff space. Thus each
homeomorphism orbit contains a neighbourhood of each of its points.
These disjoint open orbits cannot separate a connected space.
$\blacksquare$
