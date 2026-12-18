---
name: A cardinality bound from weight at most the continuum and a torsion homeomorphism group
kind: implication
hypotheses: [weight-at-most-c, torsion-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.basis_torsion
---
## Statement

A space with [weight at most the continuum](../properties/weight-at-most-c.md)
and [a torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Fix a basis of size at most $\mathfrak c$. Code each point by the subfamily
of members containing it. There are at most $2^{\mathfrak c}$ codes. Equal codes
give the same open neighbourhoods, since every open set is a union of
family members. Each code fibre therefore lies in a single class of
topologically indistinguishable points.

If a class were infinite, choose distinct points in it indexed by
$\mathbb Z$. Shifting their indices by one and fixing the other points
preserves every open set. This gives a homeomorphism of infinite order,
a contradiction. Thus each class is finite.

Each code accounts for at most countably many points, so the bound
on the number of codes also bounds the size of the space. $\blacksquare$
