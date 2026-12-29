---
name: Aspherical unions with injective fundamental groups on the overlap
kind: general
concerns: {properties: [aspherical, locally-path-connected, semilocally-simply-connected, path-connected]}
status: lean
lean: TopologyByExample.AsphericalUnion.asphericalSpace_of_amalgam
---
## Statement

Let $X$ be [locally path connected](../properties/locally-path-connected.md).
Suppose each point has a neighbourhood in which any two paths with
common endpoints are homotopic in $X$ relative to those endpoints.
Let $X=U\cup V$ be an open cover with $U,V,U\cap V$ all
[path connected](../properties/path-connected.md) and
[aspherical](../properties/aspherical.md). Suppose the inclusions
of $U\cap V$ into $U$ and $V$ induce injections on
[fundamental groups](../glossary/fundamental-group.md).

Then $X$ is aspherical, and the inclusions of $U$ and $V$ into $X$
also induce injections on fundamental groups at every basepoint.

## Proof

Fix a point in the intersection. By the
[Seifert–van Kampen theorem](seifert-van-kampen.md) the fundamental
group of $X$ there is the free product of the two fundamental groups
amalgamated along that of the intersection. The normal form theorem
for amalgamated free products embeds each factor. Indeed, after
choosing coset representatives in each factor, with the identity
representing the common subgroup, a factor element has a normal form consisting of
at most one nonidentity representative and an element of the common
subgroup. This form is trivial only for the identity.

Changing basepoints along paths preserves injectivity, since it
conjugates each homomorphism by isomorphisms. The intersection
itself injects on fundamental groups into $X$ by composition.
[Whitehead’s union theorem](aspherical-union.md) now gives
asphericity of $X$. $\blacksquare$
