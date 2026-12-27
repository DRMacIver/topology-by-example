---
name: "Countable closed pseudocharacter in countable powers"
kind: transfer
operator: countable-power
rule: iff-all
property: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) of $X$ has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md) if and only if $X$ does.

## Proof

Take the [countable product](countable-products-countable-closed-pseudocharacter.md) of copies of $X$.
For the converse use the [continuous injection](continuous-injections-countable-closed-pseudocharacter.md) sending a point to the corresponding constant sequence. $\blacksquare$
