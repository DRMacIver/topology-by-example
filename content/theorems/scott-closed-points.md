---
name: Closed points of a Scott space form a closed discrete subspace
kind: general
concerns:
  properties: [scott, discrete, has-closed-point]
status: lean
lean: TopologyByExample.ScottTopologySpace.isClosed_of_closedPoints
---
## Statement

In a space with the [Scott topology](../properties/scott.md), every
subset of the set of [closed points](../properties/has-closed-point.md)
is closed in the whole space.

## Proof

Let $S$ consist of closed points. Each $s\in S$ has no point other
than itself below it in the
[specialisation preorder](../glossary/specialisation-preorder.md).
Thus $S$ is a lower set and its nonempty directed subsets are
singletons. If $\{s\}$ has least upper bound $x$, then $x\le s$
and hence $x=s$. This shows that $S$ is closed under all existing
directed suprema, so its complement is Scott-open. $\blacksquare$
