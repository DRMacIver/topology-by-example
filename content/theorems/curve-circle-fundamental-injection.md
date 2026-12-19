---
name: "Injective circle maps and the fundamental group"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, finite-fundamental-group], spaces: [circle]}
status: lean
lean: TopologyByExample.CurveRank.injective_fundamental
---
## Statement

Suppose $X$ satisfies either of the following conditions.

* $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and has
  [dimension at most one](../properties/dim-at-most-one.md).
* $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

For any continuous injection $e:S^1\to X$ from the
[circle](../spaces/circle/index.md), the homomorphism
$$
e_*:\pi_1(S^1,1)\to\pi_1(X,e(1))
$$
is injective.

## Proof

Suppose two loops on the circle become homotopic relative to the
endpoints after composition with $e$. Combine $e$ and such a homotopy
into a map from the disjoint union of the circle and the unit square.
[Factor this map](curve-compact-factor.md) through a compact Hausdorff
space $K$ of dimension at most one mapping injectively to $X$.
The lifted circle is embedded in $K$. All equalities on the boundary
of the square still hold by injectivity.

The inverse parametrisation on the closed circle in $K$
[extends to a map](circle-extension-dimension-one.md) $K\to S^1$.
Composing with the lifted homotopy gives a homotopy of the original
loops relative to their endpoints. $\blacksquare$
