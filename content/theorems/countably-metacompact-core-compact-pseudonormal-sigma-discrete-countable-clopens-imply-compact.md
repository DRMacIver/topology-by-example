---
name: Compactness of countably metacompact core-compact σ-discrete pseudonormal spaces with countably many clopens
kind: implication
hypotheses: [core-compact, pseudonormal, sigma-discrete, countably-metacompact, countably-many-clopen-sets]
conclusion: compact
status: lean
lean: TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_countablyMetacompact
lean_proof: >-
  TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_countablyMetacompact
  (.inr h1) (fun _ ↦ TopologyByExample.CountablyManyClopenSets.finite_range)
---
## Statement

A [core-compact](../properties/core-compact.md)
[pseudonormal](../properties/pseudonormal.md)
[σ-discrete](../properties/sigma-discrete.md) space is
[compact](../properties/compact.md) if it is
[countably metacompact](../properties/countably-metacompact.md)
and has [countably many clopen sets](../properties/countably-many-clopen-sets.md).

## Proof

Countable metacompactness makes each
[singleton closure countably compact](t0-countably-metacompact-countable-dimensional-closed-point.md).
The countability of the clopen algebra forces each locally constant
map to $\mathbb N$ to have
[finite image](countable-clopens-locally-constant-finite.md).
These are the two hypotheses of the
[compactness criterion](sigma-discrete-compact-point-closures.md)
for core-compact σ-discrete pseudonormal spaces. $\blacksquare$
