---
name: Semilocal simple connectivity from Euler characteristic zero for countably metacompact pseudonormal spaces with countable dispersion
kind: implication
hypotheses: [countably-metacompact, pseudonormal, has-countable-dispersion-set, euler-characteristic-zero]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DimensionClosedCurves.dispersion_semiSimple_of_euler
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) space $X$
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and [Euler characteristic zero](../properties/euler-characteristic-zero.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

The hypothesis on the Euler characteristic includes finite dimensionality
of $H_1(X;\mathbb Q)$. Thus the
[first homology criterion](countably-metacompact-pseudonormal-dispersion-first-homology-semilocal.md)
applies with $R=\mathbb Q$. $\blacksquare$
