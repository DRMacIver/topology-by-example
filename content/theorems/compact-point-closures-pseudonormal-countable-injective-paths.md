---
name: 'Splicing injective paths with compact point closures and a countable homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, countable-homeomorphism-group, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.SmallClassRetraction.paths
lean_proof: >-
  TopologyByExample.SmallClassRetraction.paths h1 TopologyByExample.CompactPointClosures.fibres_countable
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
[pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md).
Suppose the [homeomorphism group](../properties/countable-homeomorphism-group.md) is countable.
Then $X$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every permutation of a class of indistinguishable points extends by the
identity to a homeomorphism, since it preserves each open set.
Hence each class lies in a single orbit and is countable.
The [splicing criterion](pseudonormal-countable-classes-injective-paths.md)
now applies. $\blacksquare$
