---
name: Open components from pseudocompactness and closed cozero sets
kind: general
concerns:
  properties: [pseudocompact, open-components]
status: lean
lean: TopologyByExample.PseudocompactSpace.openComponents_of_closedCozero
---
## Statement

If every cozero set in a [pseudocompact](../properties/pseudocompact.md)
space is closed, then the space has [open components](../properties/open-components.md).

## Proof

A countable union of clopen sets is a cozero set. For example,
sum their indicator functions with weights $2^{-n}$ and use uniform
convergence. Thus the union is clopen.

Suppose $U_0\supsetneq U_1\supsetneq\cdots$ are clopen. Give each
difference $U_n\setminus U_{n+1}$ the value $n$ and give the complement
of their union the value zero. This unbounded function is continuous
since all the pieces are open, contradicting pseudocompactness.

Every point therefore has a minimal clopen neighbourhood, since
otherwise one could recursively choose strictly smaller ones. This
neighbourhood is connected, as a disconnection would give a smaller
clopen neighbourhood. Hence every point lies in the interior of its
component. $\blacksquare$
