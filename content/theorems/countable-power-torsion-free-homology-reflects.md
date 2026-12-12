---
name: Countable powers reflect torsion-free homology
kind: transfer
operator: countable-power
clauses:
  - [~result.torsion-free-homology, arg1.torsion-free-homology]
status: lean
lean: TopologyByExample.CWComplexes.piNat_torsionFreeHomology_reflect
---
## Statement

[Torsion-free homology](../properties/torsion-free-homology.md)
of the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ implies the same property for $X$.

## Proof

Projection to coordinate zero has a continuous section sending each
point to the constant sequence at that point. In each degree the induced maps on singular homology
with $\mathbb Z$ coefficients thus exhibit the homology of the retract as
a direct summand of the homology of the power.
A subgroup of a torsion-free group is torsion-free. $\blacksquare$
