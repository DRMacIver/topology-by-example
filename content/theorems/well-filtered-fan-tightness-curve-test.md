---
name: 'Testing dimension-one homotopy and homology by fan selection in the Kolmogorov quotient'
kind: general
concerns:
  properties: [dim-at-most-one, r0, well-filtered, coherent, pseudoradial, countable-fan-tightness]
status: lean
lean: TopologyByExample.CurveQuotientTests.filtered
---
## Statement

Suppose $X$ is [coherent](../properties/coherent.md),
[well-filtered](../properties/well-filtered.md),
[$R_0$](../properties/r0.md) and [pseudoradial](../properties/pseudoradial.md),
with [countable fan tightness](../properties/countable-fan-tightness.md)
and [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is aspherical, its fundamental groups and integral homology
groups are torsion-free, and $H_j(X;\mathbb Z)=0$ for $j\ge 2$.

## Proof

The Kolmogorov quotient is [$T_1$](kolmogorov-quotient-r0.md),
[coherent](kolmogorov-quotient-coherent.md) and
[well-filtered](kolmogorov-quotient-well-filtered.md), hence
[$k_2$-Hausdorff](t1-coherent-well-filtered-implies-k2-hausdorff.md)
with [unique sequential limits](k2-hausdorff-implies-unique-sequential-limits.md).
It retains [pseudoradiality](kolmogorov-quotient-pseudoradial.md),
[countable fan tightness](kolmogorov-quotient-countable-fan-tightness.md)
and the [dimension bound](kolmogorov-quotient-dim-at-most-one.md).
Apply the [fan tightness test](pseudoradial-fan-tightness-curve-test.md)
and transfer the conclusions along the
[homotopy equivalence](kolmogorov-quotient-homotopy-equivalence.md).
$\blacksquare$
