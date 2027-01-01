---
name: 'Splicing injective paths with compact point closures and an abelian homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, abelian-homeomorphism-group, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.SmallClassRetraction.paths
lean_proof: >-
  TopologyByExample.SmallClassRetraction.paths h1 TopologyByExample.CompactPointClosures.fibres_abelian
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
[pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md).
Suppose the [homeomorphism group](../properties/abelian-homeomorphism-group.md) is abelian.
Then $X$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every permutation of a class of indistinguishable points extends by the
identity to a homeomorphism, since it preserves each open set.
Three distinct points in one class would therefore yield two
noncommuting transpositions. Each class has at most two points.
The [splicing criterion](pseudonormal-countable-classes-injective-paths.md)
now applies. $\blacksquare$
