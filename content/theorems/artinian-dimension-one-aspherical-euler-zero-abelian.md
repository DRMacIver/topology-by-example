---
name: Fundamental groups of aspherical Artinian spaces with Euler characteristic zero in dimension at most one
kind: implication
hypotheses: [artinian, dim-at-most-one, path-connected, aspherical, euler-characteristic-zero]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.ArtinianSpace.abelian_of_aspherical_euler
---
## Statement

Every [path connected](../properties/path-connected.md)
[aspherical](../properties/aspherical.md) [Artinian](../properties/artinian.md)
space of [covering dimension at most one](../properties/dim-at-most-one.md)
with [vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
has [abelian fundamental groups](../properties/abelian-fundamental-group.md).

## Proof

Fix a basepoint $x$. All the fundamental groups are
[free](artinian-dimension-one-free-fundamental-groups.md).
A free group $G$ admits [partial lifts](order-two-partial-lifts.md),
since sending the members of a free basis to the corresponding
letters of $F(G)$ gives a section of $F(G)\to G$.

It follows that the [first Betti number is one](partial-lifts-aspherical-euler-zero-betti-one.md).
Thus $\pi_1(X,x)$ is [cyclic](free-fundamental-group-betti-one-cyclic.md)
and hence abelian. $\blacksquare$
