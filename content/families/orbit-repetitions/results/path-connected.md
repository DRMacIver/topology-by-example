---
name: 'Path connectedness'
status: lean
lean: TopologyByExample.OrbitRepetition.pathConnected_iff
order: 15
---
## Statement

The space $R(X)$ is path connected if and only if $X$ is path connected.

## Proof

*From the factor.* For two points of $R(X)$ join their entries by
paths in each coordinate. Use the [coordinate homotopy formula](homotopy.md)
with $Y$ a singleton. If the two points are in $\prod_i B_i$ with
every $B_i$ path connected, choosing the paths in $B_i$ keeps the
whole path in that box.

*To the factor.* Project onto $X$ by the continuous surjection $p_0$. $\blacksquare$
