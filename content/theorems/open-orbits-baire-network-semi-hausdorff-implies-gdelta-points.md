---
name: Gδ points from a σ-locally finite network in a semi-Hausdorff Baire space with open orbits
kind: implication
hypotheses: [open-orbits, baire, sigma-locally-finite-network, semi-hausdorff]
conclusion: gdelta-points
status: lean
lean: TopologyByExample.OrbitInteriors.gdelta_points
---
## Statement

Every [semi-Hausdorff](../properties/semi-hausdorff.md)
[Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Fix $x$ and choose a [countable family of open neighbourhoods of $x$ refining the regular open ones](open-orbits-baire-network-regular-open-neighbourhoods.md).
For each $y\ne x$ some regular open neighbourhood of $x$ omits $y$, so a
member of this family omits $y$. The intersection of the family
is therefore $\{x\}$. $\blacksquare$
