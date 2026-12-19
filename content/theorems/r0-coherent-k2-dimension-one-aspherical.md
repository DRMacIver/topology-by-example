---
name: Asphericity for compactly generated coherent R₀ spaces of dimension at most one
kind: implication
hypotheses: [r0, coherent, k2-space, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.KolmogorovQuotient.coherent_aspherical
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[coherent](../properties/coherent.md) [$R_0$](../properties/r0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
is [aspherical](../properties/aspherical.md).

## Proof

Take the Kolmogorov quotient $Y$. It is [$T_1$](kolmogorov-quotient-r0.md),
[coherent](kolmogorov-quotient-coherent.md) and
[compactly generated](kolmogorov-quotient-k2-space.md).
Its [covering dimension](kolmogorov-quotient-covering-dimension.md)
is at most one, so it is [sober](finite-dimensional-t1-implies-sober.md)
and hence [well-filtered](sober-implies-well-filtered.md).
It follows that [compact sets in $Y$ are closed](t1-coherent-well-filtered-k2-space-implies-kc.md),
so $Y$ is [weak Hausdorff](kc-space-implies-weak-hausdorff.md).
The [quotient map](kolmogorov-quotient-homotopy-equivalence.md) is a
homotopy equivalence.

All [higher homotopy groups of $Y$](weak-hausdorff-dimension-one-aspherical.md)
vanish. The homotopy equivalence induces isomorphisms on these groups
at each basepoint. $\blacksquare$
