---
name: 'Sequential nodec $R_0$ spaces are Fréchet–Urysohn'
kind: implication
hypotheses: [sequential, nodec, r0]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.NodecSpace.frechet_of_sequential
lean_proof: "@TopologyByExample.NodecSpace.frechet_of_sequential X t h1 h2 (.inl h3)"
---
## Statement

Every [sequential](../properties/sequential.md)
[nodec](../properties/nodec.md) [$R_0$](../properties/r0.md) space is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

For each $A$, the set of limits of sequences in $A$ is
[sequentially closed](nodec-sequential-closure-idempotent.md).
It is therefore closed and contains $A$, so it contains $\overline A$.
$\blacksquare$
