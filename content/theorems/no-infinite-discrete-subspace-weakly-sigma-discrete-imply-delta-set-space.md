---
name: Weakly $\sigma$-discrete spaces without infinite discrete subspaces are $\Delta$-spaces
kind: implication
hypotheses: [weakly-sigma-discrete, no-infinite-discrete-subspace]
conclusion: delta-set-space
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.delta_of_noInfiniteDiscrete
---
## Statement

Every [weakly $\sigma$-discrete](../properties/weakly-sigma-discrete.md)
space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

Write $X=\bigcup_n D_n$ with each $D_n$ discrete and each
$F_n=\bigcup_{i<n}D_i$ closed. Since each $D_n$ is finite,
so is each $F_n$. The sets $F_n$ are therefore
[$\Delta$-spaces](finite-implies-delta-set-space.md).
They cover $X$, so the result follows by taking a
[countable closed union](delta-set-space-closed-unions.md).
$\blacksquare$
