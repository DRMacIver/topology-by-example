---
name: Independence of an ordered family of marked circles
kind: general
concerns:
  properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set]
  spaces: [circle]
status: lean
lean: TopologyByExample.CurveRank.independent_circles
---
## Statement

Suppose $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Let $(e_i:S^1\to X)_{i\in I}$ be continuous injections indexed by a
linearly ordered set. Suppose every $e_i(S^1)$ has a point on none
of the $e_j(S^1)$ with $j>i$.

For any nonzero commutative ring $R$, fix a generator of
$H_1(S^1;R)\cong R$. Its images under the $e_i$ are linearly
independent in $H_1(X;R)$.

## Proof

A relation involves only finitely many indices. Write these in increasing
order and keep their marks. The [finite marked-circle argument](curve-marked-circles-homology.md)
shows that the coefficients vanish. Indeed, it factors the circles and
a chain witnessing the relation through a compact Hausdorff space of
dimension at most one, then detects the first nonzero coefficient by a
circle-valued map constant on every later circle in the relation.
Finite generation is needed there only to turn independence into a
finite numerical bound. $\blacksquare$
