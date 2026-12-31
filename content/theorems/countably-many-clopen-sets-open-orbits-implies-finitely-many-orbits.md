---
name: Countably many clopen sets force an open orbit partition to be finite
kind: implication
hypotheses: [open-orbits, countably-many-clopen-sets]
conclusion: finitely-many-orbits
status: lean
lean: TopologyByExample.OpenOrbitsSpace.finite_of_countablyManyClopenSets
---
## Statement

Every space with [open homeomorphism orbits](../properties/open-orbits.md)
and [countably many clopen sets](../properties/countably-many-clopen-sets.md)
has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Send each point to its orbit. The map is constant on each orbit, and
each orbit is open, so the map is locally constant. It therefore takes
[only finitely many values](countable-clopens-locally-constant-finite.md),
one for each orbit. $\blacksquare$
