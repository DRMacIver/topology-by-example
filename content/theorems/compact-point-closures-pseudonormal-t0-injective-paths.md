---
name: 'Splicing injective paths with compact point closures in pseudonormal T₀ spaces'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, t0, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.SmallClassRetraction.paths
lean_proof: >-
  TopologyByExample.SmallClassRetraction.paths h1 TopologyByExample.CompactPointClosures.fibres_t0
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
[pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md).
Suppose the space is [$T_0$](../properties/t0.md).
Then $X$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Indistinguishability classes are singletons by the $T_0$ axiom.
The [splicing criterion](pseudonormal-countable-classes-injective-paths.md)
now applies. $\blacksquare$
