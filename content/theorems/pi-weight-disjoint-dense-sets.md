---
name: 'Disjoint dense sets from a small π-base'
kind: general
concerns:
  properties: [omega-resolvable, countable-pi-weight]
status: lean
lean: TopologyByExample.MeasureInterval.disjoint_dense
---
## Statement

Let $\kappa$ be infinite. Suppose that $X$ has a
[$\pi$-base](../properties/countable-pi-weight.md)
of size at most $\kappa$ and every nonempty open set has at least
$\kappa$ points. Then $X$ has a family of pairwise disjoint dense
sets indexed by $\kappa$.

## Proof

Let $\mathcal B$ be the given $\pi$-base. Well order
$\kappa\times\mathcal B$ in the order type of its cardinality.
At stage $(i,B)$ choose a point $x_{i,B}$ of $B$ that has never
been chosen. This is possible since fewer than $\kappa$ points
have been used, even if $\kappa$ is singular. For each $i$ let
$D_i=\{x_{i,B}:B\in\mathcal B\}$. These sets are pairwise disjoint
and meet every member of the $\pi$-base, hence are dense.
If $X$ is empty the family indexed by $\kappa$ consists of empty sets. $\blacksquare$

In particular $X$ is [$\omega$-resolvable](../properties/omega-resolvable.md).
This extends the [corresponding result for a base](large-open-sets-omega-resolvable.md).
