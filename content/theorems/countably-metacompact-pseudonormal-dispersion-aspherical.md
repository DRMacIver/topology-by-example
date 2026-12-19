---
name: Asphericity for countably metacompact pseudonormal spaces with countable dispersion
kind: implication
hypotheses: [countably-metacompact, pseudonormal, has-countable-dispersion-set]
conclusion: aspherical
status: lean
lean: TopologyByExample.DimensionClosedCurves.dispersion_aspherical
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) space $X$
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [aspherical](../properties/aspherical.md).

## Proof

By the [closed-point construction](countably-metacompact-pseudonormal-dispersion-closed-points.md),
$X$ is homotopy equivalent to a Hausdorff space $Y$ with a countable
dispersion set.
The [higher homotopy groups of $Y$ vanish](r1-dispersion-aspherical.md).
A homotopy equivalence induces isomorphisms on these groups at
each basepoint, so they also vanish for $X$. $\blacksquare$
