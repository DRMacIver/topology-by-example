---
name: Compactness of locally relatively compact σ-discrete pseudonormal pseudocompact spaces
kind: implication
hypotheses: [locally-relatively-compact, pseudonormal, sigma-discrete, pseudocompact]
conclusion: compact
status: lean
lean: TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_locallyRelativelyCompact
lean_proof: >-
  TopologyByExample.PseudonormalSpace.compact_of_sigmaDiscrete_locallyRelativelyCompact
  (fun _ ↦ TopologyByExample.PseudocompactSpace.finite_range)
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[pseudonormal](../properties/pseudonormal.md)
[σ-discrete](../properties/sigma-discrete.md) space that is
[pseudocompact](../properties/pseudocompact.md) is
[compact](../properties/compact.md).

## Proof

The space is [weakly locally compact](locally-relatively-compact-implies-weakly-locally-compact.md).
At each point $x$ choose an open neighbourhood $U$ with compact
closure. Then $\overline{\{x\}}$ is compact as a closed subset of
$\overline U$. Pseudocompactness gives
[finite image](pseudocompact-locally-constant-finite.md) for each locally
constant map to $\mathbb N$. Hence the
[compactness criterion](sigma-discrete-compact-point-closures.md) applies.
$\blacksquare$
