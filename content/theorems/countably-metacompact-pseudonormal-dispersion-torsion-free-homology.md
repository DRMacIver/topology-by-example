---
name: Torsion-free integral homology for countably metacompact pseudonormal spaces with countable dispersion
kind: implication
hypotheses: [countably-metacompact, pseudonormal, has-countable-dispersion-set]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.DimensionClosedCurves.dispersion_torsionFreeHomology
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) space $X$
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

By the [closed-point construction](countably-metacompact-pseudonormal-dispersion-closed-points.md),
$X$ is homotopy equivalent to a Hausdorff space $Y$ with a countable
dispersion set.
The [integral homology of $Y$ is torsion-free](r1-dispersion-torsion-free-homology.md)
in every degree. Homotopy invariance gives the same conclusion for $X$. $\blacksquare$
