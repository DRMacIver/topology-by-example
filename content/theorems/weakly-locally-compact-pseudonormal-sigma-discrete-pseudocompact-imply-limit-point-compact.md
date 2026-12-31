---
name: Limit point compactness of weakly locally compact σ-discrete pseudonormal pseudocompact spaces
kind: implication
hypotheses: [weakly-locally-compact, pseudonormal, sigma-discrete, pseudocompact]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.PseudonormalSpace.limitPointCompact_of_sigmaDiscrete_clopens_or_pseudocompact
lean_proof: >-
  TopologyByExample.PseudonormalSpace.limitPointCompact_of_sigmaDiscrete_clopens_or_pseudocompact
  (.inl h1) (.inr h4)
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[pseudonormal](../properties/pseudonormal.md)
[σ-discrete](../properties/sigma-discrete.md) space that is
[pseudocompact](../properties/pseudocompact.md) is
[limit point compact](../properties/limit-point-compact.md).

## Proof

Every locally constant map from a pseudocompact space to $\mathbb N$
has [finite image](pseudocompact-locally-constant-finite.md). Apply the
[criterion for limit point compactness](sigma-discrete-locally-constant-limit-point.md).
$\blacksquare$
