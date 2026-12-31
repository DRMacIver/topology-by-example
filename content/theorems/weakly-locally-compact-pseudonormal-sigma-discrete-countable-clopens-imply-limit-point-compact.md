---
name: Limit point compactness of weakly locally compact σ-discrete pseudonormal spaces with countably many clopens
kind: implication
hypotheses: [weakly-locally-compact, pseudonormal, sigma-discrete, countably-many-clopen-sets]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.PseudonormalSpace.limitPointCompact_of_sigmaDiscrete_clopens_or_pseudocompact
lean_proof: >-
  TopologyByExample.PseudonormalSpace.limitPointCompact_of_sigmaDiscrete_clopens_or_pseudocompact
  (.inl h1) (.inl h4)
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[pseudonormal](../properties/pseudonormal.md)
[σ-discrete](../properties/sigma-discrete.md) space with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [limit point compact](../properties/limit-point-compact.md).

## Proof

Since the clopen algebra is countable, every locally constant map to
$\mathbb N$ has [finite image](countable-clopens-locally-constant-finite.md).
Apply the [criterion for limit point compactness](sigma-discrete-locally-constant-limit-point.md).
$\blacksquare$
