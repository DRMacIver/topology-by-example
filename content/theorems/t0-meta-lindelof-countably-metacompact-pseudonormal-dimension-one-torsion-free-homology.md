---
name: Torsion-free integral homology for countably metacompact meta-Lindelöf pseudonormal T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, meta-lindelof, pseudonormal, dim-at-most-one]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.ClosedPointRetraction.meta_torsionFreeHomology
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

By the [closed-point argument](t0-meta-lindelof-countably-metacompact-pseudonormal-dimension-one-aspherical.md),
the subspace $Y$ of closed points is Hausdorff and has dimension at most
one. The retraction onto $Y$ is a homotopy equivalence.

The [integral homology of $Y$ is torsion-free](weak-hausdorff-dimension-one-torsion-free-homology.md).
The homotopy equivalence induces isomorphisms on homology in each degree. $\blacksquare$
