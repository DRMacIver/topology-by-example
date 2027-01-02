---
name: 'Abelian fundamental groups from partial lifts and zero Euler characteristic'
kind: implication
hypotheses: [partial-lifts, aspherical, path-connected, finitely-generated-fundamental-group, euler-characteristic-zero]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.abelian_of_aspherical_euler
---
## Statement

Suppose $X$ is [path connected](../properties/path-connected.md)
and [aspherical](../properties/aspherical.md), with
[finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
admitting [partial lifts](../properties/partial-lifts.md).
If $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then its [fundamental groups are abelian](../properties/abelian-fundamental-group.md).

## Proof

For the empty space the conclusion is vacuous. Otherwise fix $x\in X$. The fundamental group is
[free](partial-lifts-free-fundamental-groups.md) and its [abelianisation](degree-one-hurewicz.md)
is the first integral homology group. Each free generator thus
contributes one dimension to rational first homology. The
[first Betti number is one](partial-lifts-aspherical-euler-zero-betti-one.md),
so this group has one free generator and is cyclic. $\blacksquare$
