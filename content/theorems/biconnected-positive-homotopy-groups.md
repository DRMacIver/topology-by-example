---
name: Positive homotopy groups of biconnected spaces vanish
kind: general
concerns:
  properties: [biconnected, has-dispersion-point, aspherical, finite-fundamental-group]
status: lean
lean: TopologyByExample.BiconnectedSpace.subsingleton_homotopyGroup
---
## Statement

Let $X$ be [biconnected](../properties/biconnected.md), for instance
a space [with a dispersion point](dispersion-point-implies-biconnected.md).
For every $x\in X$ and every $n\ge 1$, the homotopy group $\pi_n(X,x)$ is trivial.

## Proof

A map of the $n$-cube sending its boundary to $x$ takes values in the
path component $P$ of $x$. Indeed, the boundary is nonempty and each
point of the cube can be joined to it by a line segment. The component
$P$ is [contractible](path-connected-subspaces-of-biconnected-spaces.md),
so it is [simply connected](contractible-implies-simply-connected.md)
and [aspherical](contractible-implies-aspherical.md). Thus the map
contracts in $P$ fixing the boundary. Composing with the inclusion
$P\hookrightarrow X$ gives the required contraction in $X$. $\blacksquare$
