---
name: Fixed-point-free homeomorphisms for partitions with abelian symmetry group
kind: implication
hypotheses: [abelian-homeomorphism-group, r0, alexandrov, at-least-four-points]
conclusion: ~homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.no_hfpp_r0
---
## Statement

An [Alexandrov](../properties/alexandrov.md) [$R_0$](../properties/r0.md)
space with [at least four points](../properties/at-least-four-points.md)
and an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
fails the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

The topology comes from a [partition](alexandrov-r0-implies-partition-topology.md).
By [commutativity](indiscrete-fibres-abelian.md), every nonsingleton
block has size two and must be preserved by every homeomorphism.
There is at most one such block, since two doubletons could be
interchanged.

There are therefore at least two singleton blocks. Permute these
without fixed points, cyclically if there are finitely many and
by pairing them off if there are infinitely many. Also exchange
the two points in the doubleton if present. This permutation
preserves the partition and has no fixed points. $\blacksquare$
