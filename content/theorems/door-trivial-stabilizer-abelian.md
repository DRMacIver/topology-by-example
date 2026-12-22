---
name: 'A trivial point stabilizer forces commutativity in a door space'
kind: implication
hypotheses: [door, ~nontrivial-point-stabilizers]
conclusion: abelian-homeomorphism-group
status: lean
lean: TopologyByExample.DoorSpace.abelian_of_trivial
---
## Statement

A [door space](../properties/door.md) with a
[trivial point stabilizer](../properties/nontrivial-point-stabilizers.md)
has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).

## Proof

Let $x$ have trivial stabilizer. Two homeomorphisms with the same value at
$x$ coincide, since the inverse of one composed with the other fixes $x$.
For every homeomorphism $f$ moving $x$, the
[transposition of $x$ and $f(x)$](door-transpositions.md) is a homeomorphism,
so it equals $f$. Every element is therefore its own inverse. Applying
this to a product gives $fg=(fg)^{-1}=g^{-1}f^{-1}=gf$. $\blacksquare$
