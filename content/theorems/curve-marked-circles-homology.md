---
name: "Bounding marked circles by the rank of first homology"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, finitely-generated-homology], spaces: [circle]}
status: lean
lean: TopologyByExample.CurveRank.marked_bound
---
## Statement

Suppose $X$ satisfies either of the following conditions.

* $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and has
  [dimension at most one](../properties/dim-at-most-one.md).
* $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

Let $R$ be a nonzero commutative ring and suppose $H_1(X;R)$ is
finitely generated over $R$. Consider continuous injections
$e_1,\ldots,e_m:S^1\to X$. On each image $e_i(S^1)$ suppose there
is a point $z_i$ lying on none of the later images. Then
$$
m\le\operatorname{rank}_R H_1(X;R),
$$
where rank is the supremum of the sizes of linearly independent sets.

## Proof

Take the images of a generator of $H_1(S^1;R)\cong R$ under the
$e_i$. Suppose a nontrivial linear combination vanishes. Represent
the generator by a cycle and take a chain in $X$ bounding the
corresponding combination of cycles. [Factor](curve-compact-factor.md)
the maps $e_i$ together with the finitely many simplices of the chain
through a compact Hausdorff space $K$ of dimension at most one mapping
injectively into $X$. The same boundary equation holds in $K$, since
distinct singular simplices remain distinct under composition with
an injection. The lifted circles are embedded and the marked points
still avoid the later circles.

Let $i$ be the first index with nonzero coefficient. The later circles
form a closed union missing the lift of $z_i$. Choose a
[degree-one map](circle-supported-degree-one.md) from the $i$th circle
to $S^1$ constant at $1$ outside a neighbourhood of that mark disjoint
from this union. Give it value $1$ on the union as well. The resulting
map on a closed subspace [extends](circle-extension-dimension-one.md)
to $K$. It takes the relation in homology to a nonzero multiple of the
generator of $H_1(S^1;R)$, a contradiction.

This proves linear independence. The rank is finite because any
independent set lifts to an independent set in a finite free module
mapping onto $H_1(X;R)$, and nonzero commutative rings satisfy the
strong rank condition. $\blacksquare$
