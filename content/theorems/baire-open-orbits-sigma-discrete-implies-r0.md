---
name: σ-discrete Baire spaces with open orbits are R₀
kind: implication
hypotheses: [open-orbits, baire, sigma-discrete]
conclusion: r0
status: lean
lean: TopologyByExample.OpenOrbitsSpace.r0_of_baire_sigmaDiscrete
---
## Statement

Every [σ-discrete](../properties/sigma-discrete.md)
[Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md)
is [R₀](../properties/r0.md).

## Proof

The [proof of the Alexandrov property](baire-open-orbits-sigma-discrete-implies-alexandrov.md)
shows that every open set is closed. Thus every open set containing
$x$ contains $\overline{\{x\}}$, which is the neighbourhood criterion
for [R₀](../properties/r0.md). $\blacksquare$
