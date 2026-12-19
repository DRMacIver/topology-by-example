---
name: Semilocal simple connectivity from finitely generated homology for countably metacompact meta-Lindelöf pseudonormal T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, meta-lindelof, pseudonormal, dim-at-most-one, finitely-generated-homology]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.ClosedPointRetraction.meta_semiSimple_of_fg_homology
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md)
[pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
with [finitely generated homology](../properties/finitely-generated-homology.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

By the [closed-point argument](t0-meta-lindelof-countably-metacompact-pseudonormal-dimension-one-aspherical.md),
the subspace $Y$ of closed points is Hausdorff and has dimension at most
one. The retraction onto $Y$ is a homotopy equivalence.

By homotopy invariance $H_1(Y;\mathbb Z)$ is finitely generated.
Hence [$Y$ is semilocally simply connected](weak-hausdorff-first-homology-semilocal.md).
Pull back a neighbourhood witnessing this at the image of a given
point. A loop in this preimage based at the given point maps to a
null-homotopic loop in $Y$ and is itself null-homotopic in $X$ by
injectivity on fundamental groups. $\blacksquare$
