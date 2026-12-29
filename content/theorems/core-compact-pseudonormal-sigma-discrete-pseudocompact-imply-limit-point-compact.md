---
name: Limit point compactness of core-compact σ-discrete pseudonormal pseudocompact spaces
kind: implication
hypotheses: [core-compact, pseudonormal, sigma-discrete, pseudocompact]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.PseudonormalSpace.limitPointCompact_of_sigmaDiscrete_clopens_or_pseudocompact
lean_proof: >-
  TopologyByExample.PseudonormalSpace.limitPointCompact_of_sigmaDiscrete_clopens_or_pseudocompact
  (.inr h1) (.inr h4)
---
## Statement

Every [core-compact](../properties/core-compact.md)
[pseudonormal](../properties/pseudonormal.md)
[σ-discrete](../properties/sigma-discrete.md) space that is
[pseudocompact](../properties/pseudocompact.md) is
[limit point compact](../properties/limit-point-compact.md).

## Proof

Pseudocompactness gives [finite image](pseudocompact-locally-constant-finite.md)
for every locally constant map to $\mathbb N$, as required by the
[criterion for limit point compactness](sigma-discrete-locally-constant-limit-point.md).
$\blacksquare$
