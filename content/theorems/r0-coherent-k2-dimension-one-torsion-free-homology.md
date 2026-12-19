---
name: Torsion-free integral homology for compactly generated coherent R₀ spaces of dimension at most one
kind: implication
hypotheses: [r0, coherent, k2-space, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.KolmogorovQuotient.coherent_curve_torsionFree
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[coherent](../properties/coherent.md) [$R_0$](../properties/r0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

By the [quotient argument](r0-coherent-k2-dimension-one-aspherical.md),
the Kolmogorov quotient $Y$ is weak Hausdorff and has dimension at most
one. The projection is a homotopy equivalence.

The [integral homology of $Y$ is torsion-free](weak-hausdorff-dimension-one-torsion-free-homology.md).
The homotopy equivalence induces isomorphisms on homology in each degree. $\blacksquare$
