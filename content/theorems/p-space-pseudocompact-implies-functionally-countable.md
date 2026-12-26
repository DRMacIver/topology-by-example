---
name: Real images of pseudocompact P-spaces
kind: implication
hypotheses: [p-space, pseudocompact]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_pSpace_pseudocompact
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md)
[P-space](../properties/p-space.md) is [functionally countable](../properties/functionally-countable.md).

## Proof

Every continuous real function is
[locally constant](p-space-maps-to-gdelta-points.md) and therefore
[has finite range](pseudocompact-locally-constant-finite.md). $\blacksquare$
