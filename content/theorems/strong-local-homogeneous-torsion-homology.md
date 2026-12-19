---
name: "Detecting local path connectedness by torsion in integral homology"
kind: implication
hypotheses: [strongly-locally-homogeneous, homogeneous, ~torsion-free-homology]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.StrongLocalPaths.of_torsion_homology
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) and
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md).
If the [integral homology of $X$ has nontrivial torsion](../properties/torsion-free-homology.md),
then $X$ is [locally path connected](../properties/locally-path-connected.md).

## Proof

Otherwise the Kolmogorov quotient would be
[totally path disconnected](strong-local-pathless-quotient.md)
and would therefore have
[torsion-free integral homology](totally-path-disconnected-implies-torsion-free-homology.md).
The quotient map is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md),
so it induces isomorphisms on integral homology.
This contradicts the hypothesis. $\blacksquare$
