---
name: 'σ-discrete T₀ $\Delta$-spaces are weakly σ-discrete'
kind: implication
hypotheses: [t0, sigma-discrete, delta-set-space]
conclusion: weakly-sigma-discrete
status: lean
lean: TopologyByExample.DeltaSetSpace.weaklySigmaDiscrete
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[T₀](../properties/t0.md) [$\Delta$-space](../properties/delta-set-space.md)
is [weakly σ-discrete](../properties/weakly-sigma-discrete.md).

## Proof

Write $X=\bigcup_n D_n$ with each $D_n$ discrete. Apply the
[closed cover criterion](delta-set-space-closed-cover-criterion.md)
to the increasing cover $H_n=\bigcup_{i<n}D_i$. The resulting closed
sets $F_n\subseteq H_n$ cover $X$. Each $F_n$ is covered by the finitely
many discrete traces $F_n\cap D_i$ for $i<n$, so it has
[finite Cantor–Bendixson rank](finite-discrete-cover-t0-finite-cantor-bendixson-rank.md)
and is therefore [weakly σ-discrete](finite-cantor-bendixson-rank-implies-weakly-sigma-discrete.md).
The conclusion follows by [countable closed unions](weakly-sigma-discrete-closed-unions.md).
$\blacksquare$
