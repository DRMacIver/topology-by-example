---
name: Indiscrete spaces are hyperconnected
kind: implication
hypotheses: [indiscrete]
conclusion: hyperconnected
status: lean
lean: TopologyByExample.preirreducibleSpace_of_indiscreteTopology
cross_ids:
  pi-base: [T000296, T000546]
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space is
[hyperconnected](../properties/hyperconnected.md): any two nonempty open sets in it meet.

## Proof

Let $X$ be indiscrete, and let $U$ and $V$ be nonempty open sets. The only nonempty
open set of $X$ is $X$ itself, so $U = V = X$, and $U \cap V = X$ is nonempty.
$\blacksquare$
