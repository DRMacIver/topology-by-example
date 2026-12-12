---
name: Countable Baire spaces with open orbits are Alexandrov
kind: implication
hypotheses: [countable, baire, open-orbits]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrov_of_countable_baire_openOrbits
---
## Statement

Every [countable](../properties/countable.md) [Baire space](../properties/baire.md)
with [open homeomorphism orbits](../properties/open-orbits.md)
is [Alexandrov](../properties/alexandrov.md).

## Proof

By the [proof of the R₀ property](countable-baire-open-orbits-implies-r0.md),
each $x$ lies in the interior of $\overline{\{x\}}$. Every point of this
closure lies in every open neighbourhood of $x$ by symmetry of
specialisation. Thus any intersection of open sets contains a
neighbourhood of each of its points, so is open. $\blacksquare$
