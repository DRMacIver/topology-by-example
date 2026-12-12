---
name: Sober hyperconnected spaces are Baire
kind: implication
hypotheses: [sober, hyperconnected]
conclusion: baire
status: lean
lean: TopologyByExample.SpecializationContractions.sober_hyperconnected_baire
---
## Statement

Every [sober](../properties/sober.md)
[hyperconnected](../properties/hyperconnected.md) space is
[Baire](../properties/baire.md).

## Proof

The empty space is Baire. Otherwise the whole space is irreducible
and closed. Its generic point belongs to every nonempty open set.
In particular, every countable intersection of dense open sets
contains this point and is dense. $\blacksquare$
