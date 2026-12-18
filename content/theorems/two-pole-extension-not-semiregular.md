---
name: Two-pole extensions of nonempty spaces fail semiregularity
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.semiregular]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.TwoPoleExtension.not_semiregularSpace
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md) of a nonempty space
is not [semiregular](../properties/semiregular.md).

## Proof

Every open neighbourhood of a pole contains the original space, which
is dense when it is nonempty. Such a neighbourhood can equal the interior
of its closure only if it is the whole extension. Yet the complement of
the other pole is a proper open neighbourhood, so regular open sets
cannot form a basis. $\blacksquare$
