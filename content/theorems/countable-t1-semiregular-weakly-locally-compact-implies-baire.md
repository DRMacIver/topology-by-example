---
name: Countable weakly locally compact semiregular T₁ spaces are Baire
kind: implication
hypotheses: [t1, semiregular, countable, weakly-locally-compact]
conclusion: baire
status: lean
lean: TopologyByExample.baire_of_countable_semiregular_weaklyLocallyCompact
---
## Statement

Every [countable](../properties/countable.md), [$T_1$](../properties/t1.md),
[semiregular](../properties/semiregular.md),
[weakly locally compact](../properties/weakly-locally-compact.md)
space is a [Baire space](../properties/baire.md).

## Proof

Every dense open set contains every isolated point, since it meets
every open singleton. Thus any intersection of dense open sets contains
the [dense set of isolated points](countable-t1-semiregular-weakly-locally-compact-dense-isolated.md)
and is dense. $\blacksquare$
