---
name: Compactness of countably metacompact weakly locally compact σ-discrete pseudonormal spaces with countably many clopens
kind: implication
hypotheses: [weakly-locally-compact, pseudonormal, sigma-discrete, countably-metacompact, countably-many-clopen-sets]
conclusion: compact
status: lean
lean: TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_countablyMetacompact
lean_proof: >-
  TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_countablyMetacompact
  (.inl h1) (fun _ ↦ TopologyByExample.CountablyManyClopenSets.finite_range)
---
## Statement

A [weakly locally compact](../properties/weakly-locally-compact.md)
[pseudonormal](../properties/pseudonormal.md)
[σ-discrete](../properties/sigma-discrete.md) space is
[compact](../properties/compact.md) if it is
[countably metacompact](../properties/countably-metacompact.md)
and has [countably many clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

By countable metacompactness, every
[singleton closure is countably compact](t0-countably-metacompact-countable-dimensional-closed-point.md).
Since the clopen algebra is countable, every locally constant map to
$\mathbb N$ has [finite image](countable-clopens-locally-constant-finite.md).
Now apply the [compactness criterion](sigma-discrete-compact-point-closures.md).
$\blacksquare$
