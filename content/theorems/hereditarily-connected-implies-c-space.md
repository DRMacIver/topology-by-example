---
name: Hereditarily connected spaces are C-spaces
kind: implication
hypotheses: [hereditarily-connected]
conclusion: c-space
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.cSpace
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md)
space is a [$C$-space](../properties/c-space.md).

## Proof

Let $x\in U$ with $U$ open. If every open neighbourhood of $x$ contains
$U$, then $U$ is the saturation of $\{x\}$ and we are done. Otherwise
choose an open neighbourhood $V$ of $x$ and $y\in U\setminus V$.
Every open neighbourhood of $y$ contains $V$ since the open sets are
linearly ordered by inclusion. Thus $x$ is in the interior of the
saturation of $\{y\}$. $\blacksquare$
