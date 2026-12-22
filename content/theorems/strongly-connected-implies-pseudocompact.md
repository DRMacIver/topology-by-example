---
name: Strongly connected spaces are pseudocompact
kind: implication
hypotheses: [strongly-connected]
conclusion: pseudocompact
status: lean
lean: TopologyByExample.StronglyConnectedSpace.pseudocompactSpace
cross_ids:
  pi-base: [T000076]
---
## Statement

Every [strongly connected](../properties/strongly-connected.md) space is
[pseudocompact](../properties/pseudocompact.md): every continuous function from it to
$\mathbb{R}$ is bounded.

## Proof

Every continuous function $f : X \to \mathbb{R}$ on a strongly connected space $X$
is constant, so its range has at most one point and is bounded (it is empty when
$X$ is). $\blacksquare$
