---
name: The quaternionic projective line
order: 1
status: lean
lean: TopologyByExample.QuaternionPlane.line_sphere
---
## Statement

The line at infinity $A=\{[0:b:c]\}$ in $\mathbb{HP}^2$ is
homeomorphic to $S^4$.

## Proof

The map $[b:c]\mapsto[0:b:c]$ is a continuous bijection from
$\mathbb{HP}^1$ onto $A$. The line is compact by the
[unit sphere argument](../compact.md), and $A$ is
[Hausdorff](../t2.md), so the map is a homeomorphism.

The classes with $b\ne0$ form an open copy of $\mathbb H$.
Indeed $u\mapsto[1:u]$ has inverse $[b:c]\mapsto b^{-1}c$.
This inverse is continuous since the corresponding map on
representatives is continuous and constant on left lines,
and the restriction over an open subset is a quotient map.
Only $[0:1]$ remains. Thus the compact Hausdorff space
$\mathbb{HP}^1$ is the one-point compactification of $\mathbb R^4$,
which stereographic projection identifies with $S^4$. $\blacksquare$
