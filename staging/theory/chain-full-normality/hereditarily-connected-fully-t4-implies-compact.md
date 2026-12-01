---
name: Hereditarily connected and fully T₄ implies compact
kind: implication
hypotheses: [hereditarily-connected, fully-t4]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_hereditarilyConnectedSpace_of_fullyT4Space
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md)
[fully T₄](../properties/fully-t4.md) space is [compact](../properties/compact.md).

## Proof

The empty space is compact. Otherwise fix a point $x$, and take an open
point-star refinement of an arbitrary open cover. The open sets are linearly
ordered by inclusion. Given any point $y$, choose refinement members containing
$x$ and $y$. One contains the other, so the larger contains both points.
Consequently the point-star at $x$ is the whole space. It lies in a member of
the original cover, which therefore covers the whole space by itself.
$\blacksquare$
