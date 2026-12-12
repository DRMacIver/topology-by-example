---
name: Countable powers reflect trivial first homology
kind: transfer
operator: countable-power
clauses:
  - [~result.trivial-first-homology, arg1.trivial-first-homology]
status: lean
lean: TopologyByExample.CWComplexes.piNat_trivialFirstHomology_reflect
---
## Statement

[Trivial first homology](../properties/trivial-first-homology.md)
of the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ implies the same property for $X$.

## Proof

Projection to coordinate zero has a continuous section sending each
point to the constant sequence at that point. In each degree the induced maps on singular homology
with $\mathbb Z$ coefficients thus exhibit the homology of the retract as
a direct summand of the homology of the power.
In particular, vanishing in degree one passes to the retract. $\blacksquare$
