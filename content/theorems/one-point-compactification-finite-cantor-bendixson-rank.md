---
name: Finite Cantor–Bendixson rank and the one-point compactification
kind: transfer
operator: one-point-compactification
rule: iff-all
property: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.onePoint_finiteRank_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) $X^*$
has [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) if
and only if $X$ does.

## Proof

A subspace has its $n$th derivative contained in the $n$th derivative of the ambient
space. Indeed, a point nonisolated in a subset remains nonisolated in any larger set
containing it. This gives one direction.

For an open subspace the derivatives agree there at each finite stage. A
neighbourhood isolating a point in the relative derivative also isolates it in the
ambient derivative, since the subspace is open. Thus if $X^{(n)}$ is empty then the
$n$th derivative of $X^*$ is contained in $\{\infty\}$, and one more step makes it
empty. $\blacksquare$
