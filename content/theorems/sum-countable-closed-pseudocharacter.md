---
name: "Countable closed pseudocharacter in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: countable-closed-pseudocharacter
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) has [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md) if and only if both summands do.

## Proof

A regular Gδ representation of a singleton in a summand works in
the sum after adding the summand itself. The summand is open and
closed, so the open sets remain open and their closures do not change.
Conversely, the inclusions are [continuous injections](continuous-injections-countable-closed-pseudocharacter.md). $\blacksquare$
