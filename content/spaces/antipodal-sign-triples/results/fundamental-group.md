---
name: The fundamental group is cyclic of order two
status: lean
lean: TopologyByExample.SignTriples.fundamentalGroup
order: 3
---
## Statement

The fundamental group at every point of the [antipodal quotient](../index.md)
is isomorphic to $\mathbb Z/2\mathbb Z$.

## Proof

Choose a lift $v$ of the basepoint in the
[double covering](double-covering.md). A loop lifts from $v$ to $v$
or $-v$. Homotopy lifting makes the endpoint depend only on the based
homotopy class. The resulting sign multiplies under concatenation
because reversing all signs preserves the projection.

The covering space is [simply connected](../../nonzero-sign-triples/simply-connected.md).
In particular a path from $v$ to $-v$ projects to a loop with negative
sign. Every loop with positive sign lifts to a loop at $v$ and the
contraction of this lift projects to a contraction fixing the basepoint.
Thus the sign homomorphism is bijective. $\blacksquare$
