---
name: Finite Cantor–Bendixson rank and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: finite-cantor-bendixson-rank
status: lean
lean: TopologyByExample.AlexandroffDuplicate.finiteCantorBendixsonRankSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ has
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md) if and
only if $X$ has finite Cantor–Bendixson rank.

## Proof

All outer points are isolated, so $D(X)'\subseteq i[X]\subseteq D(X)$. Taking
derivatives preserves inclusion, since a nonisolated point remains nonisolated in a
larger subspace. Also, taking derivatives commutes with the embedding $i$. Iterating
gives $D(X)^{(n+1)}\subseteq i[X^{(n)}]\subseteq D(X)^{(n)}$, which proves both
directions. $\blacksquare$
