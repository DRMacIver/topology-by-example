---
name: Commuting homeomorphisms of an ordinal with indiscrete fibres
kind: general
concerns: {properties: [artinian, abelian-homeomorphism-group]}
status: lean
lean: TopologyByExample.OrdinalFibres.abelian_iff
---
## Statement

An [ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md)
has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
if and only if each fibre has at most two points.

## Proof

By the [product description](ordinal-indiscrete-fibres-homeomorphisms.md),
the group is abelian if and only if the symmetric group of every fibre
is abelian. A symmetric group on at most two points has at most two
elements. On three or more points the transpositions $(x\,y)$ and $(y\,z)$
do not commute for distinct $x,y,z$. $\blacksquare$
