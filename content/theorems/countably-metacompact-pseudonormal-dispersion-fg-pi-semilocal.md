---
name: Semilocal simple connectivity from finite generation of the fundamental group for path-connected countably metacompact pseudonormal spaces with countable dispersion
kind: implication
hypotheses: [countably-metacompact, pseudonormal, has-countable-dispersion-set, path-connected, finitely-generated-fundamental-group]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.DimensionClosedCurves.dispersion_semiSimple_of_fg_pi
---
## Statement

Every [path-connected](../properties/path-connected.md)
[countably metacompact](../properties/countably-metacompact.md)
[pseudonormal](../properties/pseudonormal.md) space $X$
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and a [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

For the empty space the conclusion is vacuous. Otherwise path
connectedness identifies $H_1(X;\mathbb Z)$ with the abelianisation
of the fundamental group. The images of a finite generating set
generate this abelianisation, so the
[first homology criterion](countably-metacompact-pseudonormal-dispersion-first-homology-semilocal.md)
applies over $\mathbb Z$. $\blacksquare$
