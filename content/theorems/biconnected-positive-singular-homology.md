---
name: Positive singular homology of biconnected spaces vanishes
kind: general
concerns:
  properties: [biconnected, trivial-first-homology, torsion-free-homology]
status: lean
lean: TopologyByExample.BiconnectedSpace.subsingleton_singularHomology
---
## Statement

For any [biconnected](../properties/biconnected.md) space $X$, any commutative
ring $R$ and every $n\ge 1$, the singular homology group $H_n(X;R)$ is zero.

## Proof

If all path components are singletons, every singular simplex is constant.
The [chain calculation](totally-path-disconnected-implies-trivial-first-homology.md)
then gives the result with coefficients in $R$.

Otherwise let $P$ be a path component containing two distinct points.
It [contracts](path-connected-subspaces-of-biconnected-spaces.md), and
its complement $Q$ is totally disconnected because
[two disjoint connected sets cannot both contain two points](disjoint-connected-subsets-of-biconnected.md).

Every singular simplex of $X$ has path-connected image, so it factors
uniquely through one of the inclusions of $P$ and $Q$. The same is true
of its faces, which lie in the same summand. Consequently the singular
chain complex of $X$ is the direct sum of those of $P$ and $Q$, even
when the components are not open. Both summands have zero homology
in positive degrees, by contractibility for $P$ and the constant-simplex
calculation for $Q$. $\blacksquare$
