---
name: "A regular Gδ-diagonal in countable powers"
kind: transfer
operator: countable-power
rule: iff-all
property: regular-gdelta-diagonal
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.power_iff
---
## Statement

The [countable power](../operators/countable-power.md) of $X$ has [a regular Gδ-diagonal](../properties/regular-gdelta-diagonal.md) if and only if $X$ does.

## Proof

Take the [countable product](countable-products-regular-gdelta-diagonal.md) of copies of $X$.
For the converse use the [continuous injection](continuous-injections-regular-gdelta-diagonal.md) sending a point to the corresponding constant sequence. $\blacksquare$
