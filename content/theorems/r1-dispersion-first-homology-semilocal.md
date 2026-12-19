---
name: "First homology and small loops in preregular spaces with countable dispersion"
kind: general
concerns: {properties: [r1, has-countable-dispersion-set, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.DispersionCompact.r1_semiSimple
---
## Statement

A [preregular](../properties/r1.md) space $X$ with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [semilocally simply connected](../properties/semilocally-simply-connected.md)
if $H_1(X;R)$ is finitely generated over a nonzero commutative ring $R$.

## Proof

The [Kolmogorov quotient is Hausdorff](kolmogorov-quotient-r1.md), hence
has unique sequential limits. It has a
[countable dispersion set](kolmogorov-quotient-has-countable-dispersion-set.md).
The quotient map is a [homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md),
so the quotient has the same first homology and is therefore
[semilocally simply connected](unique-limits-dispersion-first-homology-semilocal.md).

For each $x\in X$, pull back a neighbourhood witnessing this property at its
image. Every loop based at $x$ in the preimage becomes nullhomotopic after
projection. The projection induces an isomorphism of fundamental groups,
so each such loop is already nullhomotopic in $X$ fixing $x$. $\blacksquare$
