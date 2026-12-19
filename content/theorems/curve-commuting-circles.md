---
name: "Commuting loops determine the same circle image"
kind: general
concerns: {properties: [weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, abelian-fundamental-group], spaces: [circle]}
status: lean
lean: TopologyByExample.CurveRank.equal_of_commuting
---
## Statement

Suppose $X$ satisfies either of the following conditions.

* $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) and has
  [dimension at most one](../properties/dim-at-most-one.md).
* $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
  and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

Let $e,f:S^1\to X$ be continuous injections and let $c$ be a path
from $e(1)$ to $f(1)$. Take a nonidentity $a\in\pi_1(S^1,1)$.
If the transport of $e_*a$ along $c$ commutes with $f_*a$ in
$\pi_1(X,f(1))$, then $e(S^1)=f(S^1)$. In particular this holds for
any two such maps into a single path component with
[abelian fundamental group](../properties/abelian-fundamental-group.md).

## Proof

Represent $a$ by a loop. Form a map from the disjoint union of two
circles, an interval and a square by using $e,f,c$ and a based homotopy
between the two products in the commutation relation.
[Factor the map](curve-compact-factor.md) through a compact Hausdorff
space $K$ of dimension at most one mapping injectively into $X$.
The two lifted circles $C,D$ are embedded. Injectivity ensures that
the lifted path still joins the prescribed points and that the lifted
homotopy witnesses the same commutation relation.

If the circles are different, neither contains the other. Indeed a
proper subcircle would embed in the real line by deleting a missing
point. Its image would be a nondegenerate compact interval, which has
cut points whereas the circle has none. Choose disjoint open sets
$U,V$ in $K$ about points of $C\setminus D$ and $D\setminus C$
respectively, with $U$ missing $D$ and $V$ missing $C$.

Take a [degree-one map](circle-supported-degree-one.md) on $C$
constant at $1$ off $U$. Set it equal to $1$ on $K\setminus U$ and
[extend](circle-extension-dimension-one.md) the resulting map on the
closed union to $K$. Do the same for $D,V$. These maps together give a
map to the figure eight $(S^1\times\{1\})\cup(\{1\}\times S^1)$.

The two commuting elements now generate an abelian subgroup of a
[free group](../spaces/figure-eight/finitely-generated-fundamental-group.md).
By Nielsen–Schreier the subgroup is free, hence cyclic. But the two
coordinate winding numbers send these elements to $(n,0)$ and $(0,n)$,
where $n\ne 0$ is the winding number of $a$. Transport along the path
does not affect winding numbers. The resulting subgroup of $\mathbb Z^2$
cannot be cyclic, a contradiction. $\blacksquare$
