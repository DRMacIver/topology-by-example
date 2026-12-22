---
name: Totally disconnected spaces are totally path disconnected
kind: implication
hypotheses: [totally-disconnected]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.of_totallyDisconnectedSpace
cross_ids:
  pi-base: [T000047]
---
## Statement

Every [totally disconnected](../properties/totally-disconnected.md) space is
[totally path disconnected](../properties/totally-path-disconnected.md): two points
joined by a path are equal.

## Proof

Let $X$ be totally disconnected and let $\gamma : [0, 1] \to X$ be a path from $x$
to $y$. The interval $[0, 1]$ is connected and $\gamma$ is continuous, so the image
$\gamma([0, 1])$ is a connected subset of $X$. It has at most one point and
contains $x$ and $y$, so $x = y$. $\blacksquare$
