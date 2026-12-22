---
name: Torsion-free fundamental groups for countably metacompact pseudonormal spaces with countable dispersion
kind: implication
hypotheses: [countably-metacompact, pseudonormal, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.DimensionClosedCurves.dispersion_torsionFree
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) space $X$
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

By the [closed-point construction](countably-metacompact-pseudonormal-dispersion-closed-points.md),
$X$ is homotopy equivalent to a Hausdorff space $Y$ with a countable
dispersion set.
At each $x\in X$ the homotopy equivalence induces an isomorphism from
$\pi_1(X,x)$ to the fundamental group of $Y$ at the image point.
The [fundamental groups of $Y$ are torsion-free](r1-dispersion-torsion-free.md). $\blacksquare$
