---
name: 'Splicing injective paths with compact point closures and a torsion homeomorphism group'
kind: implication
hypotheses: [compact-point-closures, pseudonormal, torsion-homeomorphism-group, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.SmallClassRetraction.paths
lean_proof: >-
  TopologyByExample.SmallClassRetraction.paths h1 TopologyByExample.CompactPointClosures.fibres_torsion
---
## Statement

Let $X$ be a [connected](../properties/connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md),
[pseudonormal](../properties/pseudonormal.md) space with
[compact point closures](../properties/compact-point-closures.md).
Suppose the [homeomorphism group](../properties/torsion-homeomorphism-group.md) is a torsion group.
Then $X$ is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every permutation of a class of indistinguishable points extends by the
identity to a homeomorphism, since it preserves each open set.
An infinite class would admit a permutation of infinite order by
shifting a sequence indexed by $\mathbb Z$ and fixing all remaining
points. Thus each class is finite.
The [splicing criterion](pseudonormal-countable-classes-injective-paths.md)
now applies. $\blacksquare$
