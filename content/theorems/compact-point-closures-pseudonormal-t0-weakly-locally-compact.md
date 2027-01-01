---
name: 'Compact neighbourhood closures in weakly locally compact pseudonormal T₀ spaces'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.MinimalCompact.weak
lean_proof: >-
  TopologyByExample.MinimalCompact.weak
  (TopologyByExample.MinimalCompact.smallClasses h1 TopologyByExample.CompactPointClosures.fibres_t0)
---
## Statement

A [pseudonormal](../properties/pseudonormal.md) [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
that is [weakly locally compact](../properties/weakly-locally-compact.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point [specialises to a closed point](compact-point-closures-closed-specialisations.md).
Such a closed singleton is an entire indistinguishability class.
Apply the [criterion using countable closed classes](countable-closed-classes-pseudonormal-weakly-locally-compact.md). $\blacksquare$
