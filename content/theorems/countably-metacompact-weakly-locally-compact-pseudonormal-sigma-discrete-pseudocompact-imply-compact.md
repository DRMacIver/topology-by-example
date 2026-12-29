---
name: Compactness of countably metacompact weakly locally compact σ-discrete pseudonormal pseudocompact spaces
kind: implication
hypotheses: [weakly-locally-compact, pseudonormal, sigma-discrete, countably-metacompact, pseudocompact]
conclusion: compact
status: lean
lean: TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_countablyMetacompact
lean_proof: >-
  TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_countablyMetacompact
  (.inl h1) (fun _ ↦ TopologyByExample.PseudocompactSpace.finite_range)
---
## Statement

A [weakly locally compact](../properties/weakly-locally-compact.md)
[pseudonormal](../properties/pseudonormal.md)
[σ-discrete](../properties/sigma-discrete.md) space is
[compact](../properties/compact.md) if it is both
[countably metacompact](../properties/countably-metacompact.md) and
[pseudocompact](../properties/pseudocompact.md).

## Proof

By countable metacompactness every
[singleton closure is countably compact](t0-countably-metacompact-countable-dimensional-closed-point.md).
By pseudocompactness every locally constant map to $\mathbb N$ has
[finite image](pseudocompact-locally-constant-finite.md). Apply the
[compactness criterion](sigma-discrete-compact-point-closures.md).
$\blacksquare$
