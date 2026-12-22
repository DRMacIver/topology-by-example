---
name: Semilocal simple connectivity from finitely generated homology for countably metacompact pseudonormal spaces with countable dispersion
kind: implication
hypotheses: [countably-metacompact, pseudonormal, has-countable-dispersion-set, finitely-generated-homology]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DimensionClosedCurves.dispersion_semiSimple_of_fg_homology
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) space $X$
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [finitely generated homology](../properties/finitely-generated-homology.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

In particular $H_1(X;\mathbb Z)$ is finitely generated. Apply the
[first homology criterion](countably-metacompact-pseudonormal-dispersion-first-homology-semilocal.md)
with $R=\mathbb Z$. $\blacksquare$
