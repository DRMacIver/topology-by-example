---
name: Every point specialises to a closed point under the fixed-point property
kind: general
concerns:
  properties: [fixed-point-property, has-closed-point]
status: lean
lean: TopologyByExample.FixedPointProperty.closed_specialization
---
## Statement

If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
then for every $x\in X$ the set $\overline{\{x\}}$ contains a closed
point of $X$.

## Proof

Consider the singleton closures contained in $\overline{\{x\}}$.
Every nonempty chain [has a common point](fixed-point-property-singleton-closure-chains.md).
Its closure is a lower bound for that chain. By Zorn's lemma there is
a minimal singleton closure $M$. Every point of $M$ has closure $M$.
Since $X$ is [$T_0$](fixed-point-property-implies-t0.md), there is
just one such point. $\blacksquare$
