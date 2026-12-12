---
name: The homeomorphism fixed-point property passes from a countable power to its factor
kind: transfer
operator: countable-power
clauses:
  - [~result.homeomorphism-fixed-point-property, arg1.homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.power_hfpp_reflects
lean_proof: "TopologyByExample.power_hfpp_reflects (ι := ℕ)"
---
## Statement

If the [countable power](../operators/countable-power.md) of $X$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md),
then so does $X$.

## Proof

Apply a given homeomorphism of $X$ in every coordinate. This defines a
homeomorphism of the product, since the inverse acts coordinatewise by
the inverse homeomorphism. Every coordinate of a fixed sequence is a fixed
point of the original map. $\blacksquare$
