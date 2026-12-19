---
name: Torsion-free fundamental groups for compactly generated coherent R₀ spaces of dimension at most one
kind: implication
hypotheses: [r0, coherent, k2-space, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.coherent_torsionFree
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[coherent](../properties/coherent.md) [$R_0$](../properties/r0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

By the [quotient argument](r0-coherent-k2-dimension-one-aspherical.md),
the Kolmogorov quotient $Y$ is weak Hausdorff and has dimension at most
one. The projection is a homotopy equivalence.

The [fundamental groups of $Y$ are torsion-free](weak-hausdorff-dimension-one-torsion-free.md).
The homotopy equivalence identifies the fundamental group at each point
of $X$ with the group at its image in $Y$. $\blacksquare$
