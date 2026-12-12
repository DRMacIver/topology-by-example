---
name: Countable powers reflect finitely generated total homology
kind: transfer
operator: countable-power
clauses:
  - [~result.finitely-generated-homology, arg1.finitely-generated-homology]
status: lean
lean: TopologyByExample.CWComplexes.piNat_finitelyGeneratedHomology_reflect
---
## Statement

[Finitely generated total homology](../properties/finitely-generated-homology.md)
of the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ implies the same property for $X$.

## Proof

Projection to coordinate zero has a continuous section sending each
point to the constant sequence at that point. In each degree the induced maps on singular homology
with $\mathbb Z$ coefficients thus exhibit the homology of the retract as
a direct summand of the homology of the power.
Thus the projections on homology are surjective, so images of finite
generating sets generate and the same degree bound works. $\blacksquare$
