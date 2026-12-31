---
name: 'Sequential nodec $T_D$ spaces are Fréchet–Urysohn'
kind: implication
hypotheses: [sequential, nodec, t-d]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.NodecSpace.frechet_of_sequential
lean_proof: "@TopologyByExample.NodecSpace.frechet_of_sequential X t h1 h2 (.inr h3)"
---
## Statement

Every [sequential](../properties/sequential.md)
[nodec](../properties/nodec.md) [$T_D$](../properties/t-d.md) space is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

The [idempotence of sequential closure](nodec-sequential-closure-idempotent.md)
makes every sequential closure sequentially closed, hence closed by
sequentiality. Thus each closure point is a sequence limit. $\blacksquare$
