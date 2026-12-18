---
name: "Semilocal simple connectivity in preregular spaces with finitely generated fundamental group"
kind: implication
hypotheses: [r1, dim-at-most-one, path-connected, finitely-generated-fundamental-group]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.KolmogorovQuotient.r1_semiSimple_of_fg_pi
---
## Statement

Let $X$ be a [preregular](../properties/r1.md) space of
[dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [path connected](../properties/path-connected.md) and has a
[finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md),
then it is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

The empty case is vacuous. Otherwise $H_1(X;\mathbb Z)$ is the
abelianisation of the fundamental group by the degree-one Hurewicz
theorem, so it is finitely generated.
Apply the [first homology criterion](r1-first-homology-semilocal.md). $\blacksquare$
