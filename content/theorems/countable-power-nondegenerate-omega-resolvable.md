---
name: "Countable powers of spaces with two distinct points are ω-resolvable"
kind: transfer
operator: countable-power
clauses:
  - [~arg1.nondegenerate, result.omega-resolvable]
status: lean
lean: TopologyByExample.OmegaResolvableSpace.countablePower
---
## Statement

For every [nondegenerate](../properties/nondegenerate.md) space
$X$, the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [ω-resolvable](../properties/omega-resolvable.md).

## Proof

Fix distinct points $a,b\in X$ and index the coordinates by
$\mathbb N^2$. For each $n$ prescribe $a$ in row $n$ and $b$ in
every other row. Let $D_n$ consist of the points obeying this
prescription except at finitely many coordinates. Each $D_n$
is dense because a basic open set restricts only finitely many
coordinates. Distinct prescriptions disagree on a whole row,
so the sets $D_n$ are pairwise disjoint. $\blacksquare$
