---
name: 'Anticompact $T_1$ $k_1$-spaces are discrete'
kind: implication
hypotheses: [k1-space, anticompact, t1]
conclusion: discrete
status: lean
lean: TopologyByExample.CompactTests.anticompact_discrete
---
## Statement

Anticompact $T_1$ $k_1$-spaces are discrete.

## Proof

Each compact subspace is finite and $T_1$, hence discrete. Every subset therefore has closed trace on all compact subspaces and is closed. $\blacksquare$
