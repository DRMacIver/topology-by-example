---
name: 'Under $\mathsf{PFA}$, σ-relatively compact finite-dimensional $k$-Menger $R_0$ spaces of countable spread are σ-compact'
kind: implication
hypotheses: [finite-dimensional, countable-spread, r0, k-menger, sigma-relatively-compact]
conclusion: sigma-compact
axioms: [pfa]
status: lean
lean: TopologyByExample.RelativeSpread.sigma
lean_proof: "@TopologyByExample.RelativeSpread.sigma X t h1 h4 a1 (.inl h2) (.inr (.inl h3)) h5"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [finite-dimensional](../properties/finite-dimensional.md),
[σ-relatively compact](../properties/sigma-relatively-compact.md),
[$k$-Menger](../properties/k-menger.md)
[$R_0$](../properties/r0.md) space
of [countable spread](../properties/countable-spread.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Each point closure is compact, since in an $R_0$ space every open
neighbourhood of a point contains its entire closure.

Take a countable cover by sets $B_n$ such that every open cover has
a finite subfamily covering each fixed $B_n$. Enlarge each $B_n$ to
a [compact set](pfa-relative-spread-bounds.md). The enlarged sets
still cover the space. $\blacksquare$
