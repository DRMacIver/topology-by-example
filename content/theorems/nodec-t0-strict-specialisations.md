---
name: 'Strict specialisations in $T_0$ nodec spaces'
kind: general
concerns:
  properties: [nodec, t0]
status: lean
lean: TopologyByExample.NodecSpace.closed_nonisolated
---
## Statement

In a [$T_0$](../properties/t0.md) [nodec](../properties/nodec.md)
space, if $y\in\overline{\{x\}}$ and $y\ne x$, then $y$ is closed
and nonisolated.

## Proof

If $y$ were not closed it would be
[maximal in the specialisation order](nodec-nonclosed-maximal.md).
But $y\leq_\tau x$ and $x\ne y$, contradicting antisymmetry. Also
every open neighbourhood of $y$ contains $x$, so $y$ cannot be isolated. $\blacksquare$
