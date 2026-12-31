---
name: Compactness of locally relatively compact σ-discrete pseudonormal spaces with countably many clopens
kind: implication
hypotheses: [locally-relatively-compact, pseudonormal, sigma-discrete, countably-many-clopen-sets]
conclusion: compact
status: lean
lean: TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_locallyRelativelyCompact
lean_proof: >-
  TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_locallyRelativelyCompact
  (fun _ ↦ TopologyByExample.CountablyManyClopenSets.finite_range)
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[pseudonormal](../properties/pseudonormal.md)
[σ-discrete](../properties/sigma-discrete.md) space with
[countably many clopen sets](../properties/countably-many-clopen-sets.md)
is [compact](../properties/compact.md).

## Proof

Local relative compactness gives
[weak local compactness](locally-relatively-compact-implies-weakly-locally-compact.md).
It also makes every singleton closure compact. Indeed, if $x\in U$ and
$\overline U$ is compact, $\overline{\{x\}}$ is a closed subset of
$\overline U$. Every locally constant map to $\mathbb N$ has
[finite image](countable-clopens-locally-constant-finite.md) since
the clopen algebra is countable. Apply the
[compactness criterion](sigma-discrete-compact-point-closures.md).
$\blacksquare$
