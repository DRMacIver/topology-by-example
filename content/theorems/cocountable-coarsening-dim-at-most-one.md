---
name: The cocountable coarsening of a compact Hausdorff space has dimension at most one
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.t2, result.dim-at-most-one]
status: lean
lean: TopologyByExample.CocountableAt.dimAtMostOne
lean_proof: "fun hc ht ↦ by let := hc; let := ht; exact (TopologyByExample.CocountableAt.dimAtMostOne (p := Classical.choice))"
---
## Statement

If $X$ is [compact](../properties/compact.md) and
[Hausdorff](../properties/t2.md), its
[cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has [dimension at most one](../properties/dim-at-most-one.md).

## Proof

If $X$ is empty, every cover already has the required multiplicity.
Otherwise let $(U_i)_{i<m}$ be a finite open cover of $\mathcal{C}(X)$
and choose $j$ with $p\in U_j$. In the original space $X$, the complement
$K=X\setminus U_j$ is closed and countable. Thus $K$ is compact Hausdorff and
[zero-dimensional](countable-completely-regular-implies-zero-dimensional.md).

Cover $K$ by relatively clopen sets lying in individual $U_i$.
Take a finite subcover, subtract the earlier sets from each set in turn,
and unite the pieces assigned to the same index. This gives disjoint
compact sets $K_i\subseteq U_i\setminus\{p\}$ covering $K$.
By normality of $X$ choose disjoint open neighbourhoods $G_i$ of the
$K_i$ inside $U_i\setminus\{p\}$. Indeed, separate each pair by disjoint
open sets and intersect the finitely many neighbourhoods of each $K_i$
with $U_i\setminus\{p\}$.

The $G_i$ are open in $\mathcal{C}(X)$ because they miss $p$.
Replace $G_j$ by $G_j\cup U_j$. The resulting shrinking covers the space
and no point belongs to more than two of its members. $\blacksquare$
