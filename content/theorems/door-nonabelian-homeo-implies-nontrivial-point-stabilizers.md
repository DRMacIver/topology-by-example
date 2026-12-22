---
name: 'Door spaces with a nonabelian homeomorphism group have nontrivial point stabilizers'
kind: implication
hypotheses: [door, ~abelian-homeomorphism-group]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.DoorSpace.nontrivial_stabilizers
---
## Statement

If the homeomorphism group of a [door space](../properties/door.md) is not [abelian](../properties/abelian-homeomorphism-group.md), then the space has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

We show that if some point $x$ of a door space $X$ is fixed only by the identity, then the homeomorphism group is abelian.
The [transposition of two points of the same kind is a homeomorphism](door-transpositions.md). So two distinct points of $X \setminus \{x\}$ are never of the same kind, because their
transposition would fix $x$. Hence there are at most two points of the kind of $x$ and at most one of each other kind,
and the [homeomorphism group is abelian](door-abelian-homeo-kinds.md). $\blacksquare$
