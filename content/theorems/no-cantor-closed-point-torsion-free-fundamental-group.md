---
name: 'Torsion-free fundamental groups from closed specialisations in the absence of Cantor copies'
kind: implication
hypotheses: [countable-closed-point-separation, compact-point-closures, '~contains-cantor-set']
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.torsionFree
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Suppose $X$ contains no [copy of the Cantor set](../properties/contains-cantor-set.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The [contraction of each path component](no-cantor-closed-point-finite-fundamental-group.md)
makes each fundamental group trivial. In particular it has no nonidentity
element of finite order. $\blacksquare$
