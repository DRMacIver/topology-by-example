---
name: 'A compact test for thin subsets of productively Lindelöf spaces'
kind: general
status: lean
lean: TopologyByExample.ProductivelyLindelof.countable_of_thin
concerns:
  properties: [productively-lindelof, lindelof, compact, t2, countable]
---
## Statement

Let $Y$ be a [productively Lindelöf](../properties/productively-lindelof.md)
subspace of a compact Hausdorff space $C$. Suppose $C\setminus Y$
is Lindelöf. If $S\subseteq Y$ meets each compact subset of $Y$
in a countable set, then $S$ is countable.

## Proof

Take the [Michael modification](../families/michael-modifications/index.md)
on $(C\setminus Y)\cup S$ that isolates the points of $S$ and
retains the old neighbourhoods elsewhere. Call it $M$. From any open
cover of $M$ countably many members suffice to cover $C\setminus Y$.
Their union contains the trace of an open set $V$ in $C$ containing
$C\setminus Y$. The remaining points lie in $S\cap(C\setminus V)$,
a countable set since $C\setminus V$ is a compact subset of $Y$.
Hence $M$ is Lindelöf.

In $Y\times M$ the pairs $(s,s)$ with $s\in S$ form a closed
discrete subspace. They form the inverse image of the diagonal of
$C$ under the two inclusions, and the second coordinates are isolated.
Since $Y\times M$ is Lindelöf, this subspace is countable. $\blacksquare$
