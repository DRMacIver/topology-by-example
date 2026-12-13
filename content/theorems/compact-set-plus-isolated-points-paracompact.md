---
name: A compact set together with isolated points gives a paracompact space
kind: general
concerns:
  properties: [compact, paracompact]
status: lean
lean: TopologyByExample.paracompactSpace_of_compact_and_isolated
---
## Statement

Suppose $K$ is a [compact](../properties/compact.md) subset of $X$ and
every point of $X\setminus K$ is isolated. Then $X$ is
[paracompact](../properties/paracompact.md).

## Proof

Given an open cover, take finitely many members covering $K$ and let
$W$ be their union. Keep these members and add the singleton of every
point outside $W$. This open refinement is locally finite. At a point
of $W$, the neighbourhood $W$ misses every added singleton. Outside
$W$, each point has its own singleton as a neighbourhood. $\blacksquare$
