---
name: 'An $\aleph_1$-coordinate projection of a nonmetrizable dyadic compactum'
kind: general
concerns:
  properties: [dyadic, metrizable]
status: lean
lean: TopologyByExample.Alpha.LargeTower.cube_projection
---
## Statement

For every [dyadic compactum](../properties/dyadic.md) $K$ that
is not [metrizable](../properties/metrizable.md), there is a
continuous $p:K\to\mathbb R^{\omega_1}$ with
$2^{\omega_1}\subseteq p(K)$, where $2=\{0,1\}$.

## Proof

Since a second countable compact Hausdorff space is metrizable,
$K$ has weight at least $\aleph_1$. It contains a
[copy of $2^{\omega_1}$](regular-weight-dyadic-cube.md).
For each coordinate, the two faces where it is zero and one are
disjoint compact subsets of $K$. Separate them by a continuous
real function taking the indicated values. Taking all these
functions as coordinates gives $p$. $\blacksquare$
