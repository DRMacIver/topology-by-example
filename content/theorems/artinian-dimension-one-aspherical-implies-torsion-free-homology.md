---
name: Aspherical Artinian spaces of dimension at most one have torsion-free homology
kind: implication
hypotheses: [artinian, dim-at-most-one, aspherical]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.ArtinianSpace.torsionFree_homology
---
## Statement

Every [aspherical](../properties/aspherical.md)
[Artinian](../properties/artinian.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md)
has [torsion-free homology](../properties/torsion-free-homology.md).

## Proof

Each fundamental group $G$ is
[free](artinian-dimension-one-free-fundamental-groups.md).
Choose a free basis and send each basis element $b$ to its letter
$[b]$ in the free group $F(G)$ on the underlying set of $G$. This
extends to a homomorphism splitting the projection $F(G)\to G$, so in
particular $G$ admits [partial lifts](order-two-partial-lifts.md).
The [homology theorem for aspherical spaces with partial lifts](partial-lifts-torsion-free-homology.md)
applies. $\blacksquare$
