---
name: Euler characteristic zero on a path component under a fixed-point-free symmetry
kind: general
concerns:
  properties: [open-path-components, nontrivial-point-stabilizers, homeomorphism-fixed-point-property, euler-characteristic-zero]
status: lean
lean: TopologyByExample.PointStabilizers.euler_pathComponent_iff
---
## Statement

Suppose $X$ has [open path components](../properties/open-path-components.md),
a point with [trivial stabilizer](../properties/nontrivial-point-stabilizers.md)
and a [fixed-point-free homeomorphism](../properties/homeomorphism-fixed-point-property.md).
For any path component $C$, the space $X$ has
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
if and only if $C$ does.

## Proof

There are [at most two path components, all homeomorphic](trivial-stabilizer-fixed-point-free-components.md).
If $C\ne X$, the space $X$ is therefore the topological sum of
two copies of $C$. Its rational homology in every degree is the direct
sum of two copies of that of $C$. The finiteness and vanishing
conditions for the Euler characteristic agree, and whenever defined
$\chi(X)=2\chi(C)$. $\blacksquare$
