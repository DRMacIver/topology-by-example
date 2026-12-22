---
name: Finite fundamental groups from trivial first homology for submetacompact pseudonormal T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, submetacompact, pseudonormal, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.ClosedPointRetraction.submeta_finite_of_trivial
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
with [trivial first homology](../properties/trivial-first-homology.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

By the [closed-point argument](t0-submetacompact-pseudonormal-dimension-one-aspherical.md),
the subspace $Y$ of closed points is Hausdorff and has dimension at most
one. The retraction onto $Y$ is a homotopy equivalence.

By homotopy invariance $H_1(Y;\mathbb Z)=0$, so the
[fundamental groups of $Y$ are finite](weak-hausdorff-dimension-one-trivial-first-finite-pi.md).
The homotopy equivalence induces isomorphisms on fundamental groups. $\blacksquare$
