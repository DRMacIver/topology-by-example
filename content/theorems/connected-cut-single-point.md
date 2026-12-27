---
name: Cutting a connected set at a point
kind: general
concerns:
  properties: [connected]
status: lean
lean: TopologyByExample.DendroidPasting.cut
---
## Statement

Suppose $A,B$ are closed in $X$ and have at most one point in common.
If $K\subseteq A\cup B$ is connected, then $K\cap A$ is connected
whenever nonempty.

## Proof

If $K\cap A$ were separated into two nonempty relatively closed
parts, at most one of them could meet $K\cap B$. Adjoin $K\cap B$
to that part, or to either part if both miss it. Both enlarged parts
are closed in $K$ and together they separate $K$. $\blacksquare$
