---
name: Closed subspaces of countably paracompact spaces are countably paracompact
kind: general
status: lean
lean: Topology.IsClosedEmbedding.countablyParacompactSpace
concerns:
  properties: [countably-paracompact]
---
## Statement

Let $f:X\to Y$ be a closed embedding. If $Y$ is [countably paracompact](../properties/countably-paracompact.md), then $X$ is countably paracompact.

## Proof

Identify $X$ with its closed image. Given a countable open cover of $X$, choose an open subset of $Y$ with the prescribed trace for each member, and add $Y\setminus X$. This is a countable open cover of $Y$. Take a locally finite open refinement and restrict it to $X$, discarding empty traces. It covers $X$ and refines the original cover, because a set contained in $Y\setminus X$ has empty trace. Restricting a neighbourhood witnessing local finiteness in $Y$ witnesses local finiteness in $X$. $\blacksquare$
