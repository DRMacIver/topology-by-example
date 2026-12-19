---
name: Finite fundamental groups from trivial first homology for compactly generated coherent R₀ spaces of dimension at most one
kind: implication
hypotheses: [r0, coherent, k2-space, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.KolmogorovQuotient.coherent_finite_of_trivial
---
## Statement

Every [compactly generated](../properties/k2-space.md)
[coherent](../properties/coherent.md) [$R_0$](../properties/r0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
with [trivial first homology](../properties/trivial-first-homology.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

By the [quotient argument](r0-coherent-k2-dimension-one-aspherical.md),
the Kolmogorov quotient $Y$ is weak Hausdorff and has dimension at most
one. The projection is a homotopy equivalence.

By homotopy invariance $H_1(Y;\mathbb Z)=0$, so the
[fundamental groups of $Y$ are finite](weak-hausdorff-dimension-one-trivial-first-finite-pi.md).
The homotopy equivalence induces isomorphisms on fundamental groups. $\blacksquare$
