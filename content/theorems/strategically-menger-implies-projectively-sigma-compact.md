---
name: Strategically Menger spaces are projectively σ-compact
kind: implication
hypotheses: [strategically-menger]
conclusion: projectively-sigma-compact
status: lean
lean: TopologyByExample.ProjectivelySigmaCompact.of_strategicallyMenger
---
## Statement

Every [strategically Menger](../properties/strategically-menger.md) space is [projectively σ-compact](../properties/projectively-sigma-compact.md).

## Proof

A winning strategy passes to a continuous image. Pull back the covers
as they are played, follow the strategy on the domain and for each
chosen preimage return a corresponding set from the image cover.
The replies cover the image because their preimages cover the domain.
A metrizable image is regular with every closed set a $G_\delta$,
so [the strategy gives σ-compactness](regular-gdelta-space-strategically-menger-implies-sigma-compact.md). $\blacksquare$
