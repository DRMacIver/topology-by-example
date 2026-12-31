---
name: 'Nodec $k_1$-Hausdorff $k_1$-spaces are sequential'
kind: implication
hypotheses: [k1-space, nodec, k1-hausdorff]
conclusion: sequential
status: lean
lean: TopologyByExample.Alpha.sequential_of_nodec
lean_proof: "@TopologyByExample.Alpha.sequential_of_nodec X t h1 h2 (.inr h3)"
---
## Statement

Every [nodec](../properties/nodec.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md)
[$k_1$-space](../properties/k1-space.md) is [sequential](../properties/sequential.md).

## Proof

Let $A$ be sequentially closed. Its trace on each compact subspace
is sequentially closed and thus closed, since the subspace is
[strictly Fréchet–Urysohn](nodec-compact-subspace-selection.md).
The $k_1$ property gives closedness of $A$. $\blacksquare$
