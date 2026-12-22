---
name: "Finite generation of first homology controls small loops in preregular spaces"
kind: general
concerns: {properties: [r1, dim-at-most-one, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.KolmogorovQuotient.r1_semiSimple
---
## Statement

A [preregular](../properties/r1.md) space $X$ of
[dimension at most one](../properties/dim-at-most-one.md) is
[semilocally simply connected](../properties/semilocally-simply-connected.md)
if $H_1(X;R)$ is finitely generated over some nonzero commutative ring $R$.

## Proof

The Kolmogorov quotient is [Hausdorff](kolmogorov-quotient-r1.md).
It is a [retract](retract-covering-dimension.md) by a continuous section,
so the dimension bound persists. The projection is a
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md)
and preserves first homology. Thus the quotient is
[semilocally simply connected](weak-hausdorff-first-homology-semilocal.md).

At any point pull back a neighbourhood witnessing semilocal simple
connectivity at its image. A loop based at the point and lying in this
preimage projects to a nullhomotopic loop. Since the projection induces
an isomorphism of fundamental groups, the original loop is nullhomotopic. $\blacksquare$
