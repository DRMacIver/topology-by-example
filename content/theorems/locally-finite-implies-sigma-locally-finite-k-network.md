---
name: Locally finite spaces have a locally finite k-network
kind: implication
hypotheses: [locally-finite]
conclusion: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.LocallyFiniteSpace.sigmaK
---
## Statement

Every [locally finite](../properties/locally-finite.md) space has a
[$\sigma$-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).

## Proof

Take all singletons. This family is locally finite, since each point has
a finite neighbourhood. Every [compact subset is finite](locally-finite-implies-anticompact.md),
so the singletons of its points form a finite cover inside any given open
neighbourhood of the subset. $\blacksquare$
