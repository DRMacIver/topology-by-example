---
name: 'From core-compactness to compact neighbourhoods in finite dimension under PFA (countable spread and the D-space property)'
kind: implication
hypotheses: [finite-dimensional, countable-spread, van-douwen-d-space, k-menger, core-compact]
conclusion: weakly-locally-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.RelativeSpread.local_compact
lean_proof: "@TopologyByExample.RelativeSpread.local_compact X t h1 h4 a1 (.inl h2) (.inr (.inr h3)) h5"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [finite-dimensional](../properties/finite-dimensional.md),
[core-compact](../properties/core-compact.md),
[$k$-Menger](../properties/k-menger.md)
[D-space](../properties/van-douwen-d-space.md)
of [countable spread](../properties/countable-spread.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

In a finite-dimensional D-space
[each point has compact closure](finite-dimensional-compact-point-closures.md).

By core-compactness each point has a neighbourhood $U$ such that
every open cover of the space has a finite subfamily covering $U$.
Enlarge $U$ to a [compact set](pfa-relative-spread-bounds.md), which
is still a neighbourhood of the point. $\blacksquare$
