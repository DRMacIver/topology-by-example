---
name: Infinite generation in two-point extensions of small spaces
kind: general
concerns:
  properties: [t1, finitely-generated-fundamental-group, finitely-generated-homology]
  operators: [two-open-points]
status: lean
lean: TopologyByExample.TwoOpenPoints.not_fg
---
## Statement

For an infinite [$T_1$](../properties/t1.md) space smaller than the
[compact partition number](compact-partition-number.md), the
[extension by two isolated points](../operators/two-open-points.md)
has neither [finitely generated total homology](../properties/finitely-generated-homology.md)
nor [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

The [first homology](two-open-points-first-homology.md) is not finitely
generated. Since the extension is [path connected](two-open-points-path-connected.md),
this group is the abelianisation of its fundamental group. A quotient
of a finitely generated group would be finitely generated. $\blacksquare$
