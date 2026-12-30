---
name: 'Compact images of basic neighbourhoods give the strong Choquet property'
kind: general
concerns:
  properties: [strongly-choquet, t2]
status: lean
lean: TopologyByExample.MeasureInterval.compact_strategy
---
## Statement

Let $g:X\to Y$ be an injection into a [Hausdorff](../properties/t2.md)
space. If each point of $X$ has a neighbourhood base of sets $V$
whose images $g[V]$ are compact in $Y$, then $X$ is
[strongly Choquet](../properties/strongly-choquet.md).
Continuity of $g$ is unnecessary.

## Proof

Use the neighbourhood version of the game. On the marked move
$(x_n,U_n)$ reply with such a basic neighbourhood $V_n$ of $x_n$
inside $U_n$. The images $g[V_n]$ are nested nonempty compact sets.
They are closed in the Hausdorff space $Y$, so compactness of the
first one gives a common point. Its unique preimage belongs to all
$V_n$ and hence to all $U_n$. $\blacksquare$
