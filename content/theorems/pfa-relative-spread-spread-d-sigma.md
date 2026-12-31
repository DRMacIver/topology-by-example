---
name: 'From σ-relative compactness to σ-compactness in finite dimension under PFA (countable spread and the D-space property)'
kind: implication
hypotheses: [finite-dimensional, countable-spread, van-douwen-d-space, k-menger, sigma-relatively-compact]
conclusion: sigma-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.RelativeSpread.sigma
lean_proof: "@TopologyByExample.RelativeSpread.sigma X t h1 h4 a1 (.inl h2) (.inr (.inr h3)) h5"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [finite-dimensional](../properties/finite-dimensional.md),
[σ-relatively compact](../properties/sigma-relatively-compact.md),
[$k$-Menger](../properties/k-menger.md)
[D-space](../properties/van-douwen-d-space.md)
of [countable spread](../properties/countable-spread.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

In a finite-dimensional D-space
[each point has compact closure](finite-dimensional-compact-point-closures.md).

Take a countable cover by sets $B_n$ such that every open cover has
a finite subfamily covering each fixed $B_n$. Enlarge each $B_n$ to
a [compact set](pfa-relative-spread-bounds.md). The enlarged sets
still cover the space. $\blacksquare$
