---
name: "Detecting local path connectedness by a nontrivial higher homotopy group"
kind: implication
hypotheses: [strongly-locally-homogeneous, homogeneous, ~aspherical]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.StrongLocalPaths.of_not_aspherical
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
If $X$ is not [aspherical](../properties/aspherical.md),
then $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

Otherwise the Kolmogorov quotient would be
[totally path disconnected](strong-local-pathless-quotient.md)
and would therefore have
[trivial higher homotopy groups](totally-path-disconnected-implies-aspherical.md).
The quotient map is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md),
so it induces isomorphisms on higher homotopy groups at corresponding basepoints.
This contradicts the hypothesis. $\blacksquare$
