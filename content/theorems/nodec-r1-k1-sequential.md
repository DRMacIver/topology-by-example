---
name: 'Nodec $R_1$ $k_1$-spaces are sequential'
kind: implication
hypotheses: [k1-space, nodec, r1]
conclusion: sequential
status: lean
lean: TopologyByExample.Alpha.sequential_of_nodec
lean_proof: "@TopologyByExample.Alpha.sequential_of_nodec X t h1 h2 (.inl h3)"
---
## Statement

Every [nodec](../properties/nodec.md) [$R_1$](../properties/r1.md)
[$k_1$-space](../properties/k1-space.md) is [sequential](../properties/sequential.md).

## Proof

A sequentially closed set has sequentially closed trace on every
compact subspace. Such subspaces are
[strictly Fréchet–Urysohn](nodec-compact-subspace-selection.md),
so all those traces are closed. The $k_1$ property makes the original
set closed. $\blacksquare$
