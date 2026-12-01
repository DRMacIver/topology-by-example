---
name: Compact subsets are totally disconnected
status: lean
lean: TopologyByExample.BernsteinPlane.isTotallyDisconnected_compact
---
## Statement

Every compact subset of $A$ is totally disconnected.

## Proof

Let $K$ be a compact subset of $A$, viewed in the plane, and let $S\subseteq K$
be connected. Its closure in the plane is compact, connected and contained
in $K$. If $S$ contained two distinct points, its closure would be a
nondegenerate closed connected plane set contained in $A$, contrary to the
[complement's intersection property](complement-meets-continua.md).
Thus every connected subset of $K$ has at most one point. $\blacksquare$
