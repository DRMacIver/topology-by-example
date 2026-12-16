---
name: Anticompact T₁ spaces are punctiform
kind: implication
hypotheses: [anticompact, t1]
conclusion: punctiform
status: lean
lean: TopologyByExample.punctiform_of_anticompact_t1
---
## Statement

Every [anticompact](../properties/anticompact.md) [$T_1$](../properties/t1.md)
space is [punctiform](../properties/punctiform.md).

## Proof

A compact subspace is finite, hence discrete since each point is
closed. A connected discrete subspace has at most one point.
$\blacksquare$
