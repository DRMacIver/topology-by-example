---
name: "Detecting local path connectedness by torsion in the fundamental group"
kind: implication
hypotheses: [strongly-locally-homogeneous, homogeneous, ~torsion-free-fundamental-group]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.StrongLocalPaths.of_torsion_fundamental
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
If some [fundamental group has nontrivial torsion](../properties/torsion-free-fundamental-group.md),
then $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

Otherwise the Kolmogorov quotient would be
[totally path disconnected](strong-local-pathless-quotient.md)
and would therefore have
[torsion-free fundamental groups](totally-path-disconnected-implies-torsion-free-fundamental-group.md).
The quotient map is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md),
so it induces isomorphisms on fundamental groups at corresponding basepoints.
This contradicts the hypothesis. $\blacksquare$
