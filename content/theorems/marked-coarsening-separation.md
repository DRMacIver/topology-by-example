---
name: Compact separation in a marked coarsening
kind: general
concerns:
  properties: [metrizable, k1-hausdorff, kc-space, weak-hausdorff]
status: lean
lean: TopologyByExample.MarkedCoarsening.compact_separation_iff
---
## Statement

Let $X$ be metrizable and $\varnothing\ne A\subseteq X$. Give $X[A]$
the old open sets missing $A$ and the old open sets with countable
complement. The following conditions are equivalent.

1. Every compact subset of $X$ is countable.
2. $X[A]$ is [$k_1$-Hausdorff](../properties/k1-hausdorff.md).
3. $X[A]$ is [KC](../properties/kc-space.md).
4. $X[A]$ is [weak Hausdorff](../properties/weak-hausdorff.md).

## Proof

*Countable compact sets give Hausdorff subspaces.* The identity from
$X$ is continuous and preserves countable closed sets. Metrizability
makes every countably compact subset compact. Thus both topologies have
[the same compact sets](countable-closed-coarsening-compact-subsets.md).
Under condition 1 every closed subset of an old compact set $K$ is
countable and closed in $X$, so it is closed in $X[A]$. The induced
topology on $K$ is unchanged.

*The separation implications.* If every compact subspace is Hausdorff,
adjoining any one exterior point to a compact set gives a compact Hausdorff
subspace. The original compact set is closed there, so the exterior
point is outside its closure. This gives KC. The continuous image of
a compact Hausdorff space is compact, so KC gives weak Hausdorffness.

*Weak Hausdorffness forces countability.* Fix $a\in A$. For an old
compact set $K$ missing $a$, the inclusion of $K$ into $X[A]$ has closed
image. Its complement contains $a$, so $K$ is countable. For arbitrary
compact $K$, choose old open neighbourhoods $U_n$ of $a$ with intersection
$\{a\}$. Each $K\setminus U_n$ is an old compact set missing $a$, and
their union covers $K\setminus\{a\}$. $\blacksquare$
