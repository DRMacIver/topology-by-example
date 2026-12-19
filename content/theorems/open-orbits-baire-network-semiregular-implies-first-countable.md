---
name: First countability from a σ-locally finite network in a semiregular Baire space with open orbits
kind: implication
hypotheses: [open-orbits, baire, sigma-locally-finite-network, semiregular]
conclusion: first-countable
status: lean
lean: TopologyByExample.OrbitInteriors.firstCountable
---
## Statement

Every [semiregular](../properties/semiregular.md) [Baire space](../properties/baire.md)
with [open homeomorphism orbits](../properties/open-orbits.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [first countable](../properties/first-countable.md).

## Proof

At each point take a [countable family of open neighbourhoods refining the regular open ones](open-orbits-baire-network-regular-open-neighbourhoods.md).
Semiregularity makes the regular open neighbourhoods a local base, so this
countable family is itself a local base. $\blacksquare$
