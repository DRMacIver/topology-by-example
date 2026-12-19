---
name: σ-compactness in countably tight pseudoradial spaces with a $k$-Menger strategy
kind: implication
hypotheses: [pseudoradial, countable-tightness, strategically-k-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.sigma_of_tight_pseudoradial
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.sigma_of_tight_pseudoradial X t h1 h2 h3"
---
## Statement

Every [strategically $k$-Menger](../properties/strategically-k-menger.md)
[pseudoradial](../properties/pseudoradial.md) space with
[countable tightness](../properties/countable-tightness.md) is
[σ-compact](../properties/sigma-compact.md).

## Proof

The strategy and countable tightness give
[σ-relative compactness](tight-pseudoradial-strategic-k-menger-sigma-relative.md).
In a pseudoradial space with this strategy, this implies
[σ-compactness](pseudoradial-sigma-relative-strategic-k-menger-sigma-compact.md). $\blacksquare$
