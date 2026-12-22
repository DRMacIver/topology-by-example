---
name: Subspaces with nonempty interior in Toronto spaces without isolated points
kind: general
concerns:
  properties: [toronto, finite, has-isolated-point]
status: lean
lean: TopologyByExample.TorontoSpace.homeomorph_of_interior
---
## Statement

Let $X$ be an infinite [Toronto space](../properties/toronto.md)
without [isolated points](../properties/has-isolated-point.md).
Every subspace of $X$ with nonempty interior is homeomorphic to $X$.

## Proof

Suppose $A\subseteq X$ contains a nonempty open set $U$. Its complement
$X\setminus U$ is a [proper closed set](toronto-small-closed.md), so
$|X\setminus U|<|X|$. As $X$ is infinite, $|U|=|X|$. Hence $|A|=|X|$,
and the Toronto property gives the homeomorphism. $\blacksquare$
