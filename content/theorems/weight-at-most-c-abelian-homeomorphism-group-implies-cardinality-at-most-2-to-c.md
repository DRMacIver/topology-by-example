---
name: A cardinality bound from weight at most the continuum and an abelian homeomorphism group
kind: implication
hypotheses: [weight-at-most-c, abelian-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.basis_abelian
---
## Statement

A space with [weight at most the continuum](../properties/weight-at-most-c.md)
and [an abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Fix a basis of size at most $\mathfrak c$. Code each point by the subfamily
of members containing it. There are at most $2^{\mathfrak c}$ codes. Equal codes
give the same open neighbourhoods, since every open set is a union of
family members. Each code fibre therefore lies in a single class of
topologically indistinguishable points.

All permutations within one class extend by the identity to
homeomorphisms, since they preserve every open set. Three distinct points
in one class would give two noncommuting transpositions. Each class thus
has at most two points.

Each code accounts for at most countably many points, so the bound
on the number of codes also bounds the size of the space. $\blacksquare$
