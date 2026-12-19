---
name: Finite fundamental groups from trivial first homology for countably metacompact pseudonormal spaces with countable dispersion
kind: implication
hypotheses: [countably-metacompact, pseudonormal, has-countable-dispersion-set, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.DimensionClosedCurves.dispersion_finite_of_trivial
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) space $X$
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [trivial first homology](../properties/trivial-first-homology.md)
has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

By the [closed-point construction](countably-metacompact-pseudonormal-dispersion-closed-points.md),
$X$ is homotopy equivalent to a Hausdorff space $Y$ with a countable
dispersion set.
By homotopy invariance $H_1(Y;\mathbb Z)=0$. Hence
[every fundamental group of $Y$ is finite](r1-dispersion-trivial-first-finite-pi.md).
The homotopy equivalence identifies each fundamental group of $X$
with one of these groups. $\blacksquare$
