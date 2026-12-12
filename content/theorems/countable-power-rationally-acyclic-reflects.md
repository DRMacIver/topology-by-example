---
name: Countable powers reflect rational acyclicity
kind: transfer
operator: countable-power
clauses:
  - [~result.rationally-acyclic, arg1.rationally-acyclic]
status: lean
lean: TopologyByExample.CWComplexes.piNat_rationallyAcyclic_reflect
---
## Statement

[Rational acyclicity](../properties/rationally-acyclic.md)
of the [countable power](../operators/countable-power.md) $X^{\mathbb N}$ implies the same property for $X$.

## Proof

Projection to coordinate zero has a continuous section sending each
point to the constant sequence at that point. In each degree the induced maps on singular homology
with $\mathbb Q$ coefficients thus exhibit the homology of the retract as
a direct summand of the homology of the power.
Vanishing in positive degrees therefore passes to the retract. Path connectedness also passes to it by continuity and surjectivity. $\blacksquare$
