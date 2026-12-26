---
name: 'An almost P countable power forces an indiscrete base'
kind: transfer
operator: countable-power
clauses:
  - [~result.almost-p-space, arg1.indiscrete]
status: lean
lean: TopologyByExample.AlmostPSpace.indiscrete_of_power
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is an [almost P-space](../properties/almost-p-space.md), then $X$ is
[indiscrete](../properties/indiscrete.md).

## Proof

Suppose $U$ is a nonempty open set of $X$. The set $U^{\mathbb N}$
is the intersection of the countably many open cylinders requiring
membership in $U$ in one coordinate. It contains a constant sequence,
so it must contain a nonempty basic open box. Such a box leaves some
coordinate unrestricted, and therefore $U=X$. $\blacksquare$
