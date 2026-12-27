---
name: Asphericity of wedges with contracting neighbourhoods
kind: general
concerns: {operators: [wedge], properties: [aspherical, locally-path-connected, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.WedgeAt.aspherical_of_contractions
---
## Statement

Let $X,Y$ be [aspherical](../properties/aspherical.md)
[T₁ spaces](../properties/t1.md), and form $Z=X\vee Y$ by identifying
$x\in X$ with $y\in Y$. Suppose $x$ has an open neighbourhood $A$
contracting in itself to $x$ with $x$ fixed, and $y$ has such a
neighbourhood $B$.

Assume $Z$ is [locally path connected](../properties/locally-path-connected.md)
and that each of its points has a neighbourhood in which any two paths
with the same endpoints are homotopic in $Z$ relative to those endpoints.
Then $Z$ is aspherical.

## Proof

The open sets $U=X\vee B$ and $V=A\vee Y$ cover $Z$. On $U$, contract
$B$ and leave $X$ fixed. These homotopies agree at the vertex, and both
summands are closed in $U$. This gives a deformation retraction onto $X$.
Likewise $V$ deformation retracts onto $Y$, and contracting both $A$ and
$B$ together contracts $U\cap V$.

The collapse $Z\to X$ restricts to the retraction on $U$. Thus the
inclusion $U\to Z$ followed by this collapse induces an isomorphism on
fundamental groups at every basepoint in $U$. In particular the inclusion
induces injections, as does $V\to Z$ by the same argument. The overlap
has trivial fundamental group. All three pieces are aspherical, so the
conclusion follows by [Whitehead’s union theorem](aspherical-union.md). $\blacksquare$
