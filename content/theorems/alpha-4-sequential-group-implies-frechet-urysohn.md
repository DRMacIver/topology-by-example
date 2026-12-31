---
name: 'Sequential $\alpha_4$ groups are Fréchet–Urysohn'
kind: implication
hypotheses: [admits-topological-group-structure, sequential, alpha-4]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.frechet_of_group
lean_proof: >-
  @TopologyByExample.Alpha.frechet_of_group X t h1 h2 h3
---
## Statement

Every [sequential](../properties/sequential.md)
[topological group](../properties/admits-topological-group-structure.md)
with [$\alpha_4$](../properties/alpha-4.md) is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

For $A\subseteq X$, the set of limits of sequences in $A$ is
[sequentially closed](alpha-4-group-sequential-closure.md), hence closed.
It contains $A$ by constant sequences, so it contains $\overline A$.
$\blacksquare$
