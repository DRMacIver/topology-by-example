---
name: A cardinality bound from weight at most the continuum and a countable homeomorphism group
kind: implication
hypotheses: [weight-at-most-c, countable-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.basis_countable
---
## Statement

A space with [weight at most the continuum](../properties/weight-at-most-c.md)
and [a countable homeomorphism group](../properties/countable-homeomorphism-group.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Fix a basis of size at most $\mathfrak c$. Code each point by the subfamily
of members containing it. There are at most $2^{\mathfrak c}$ codes. Equal codes
give the same open neighbourhoods, since every open set is a union of
family members. Each code fibre therefore lies in a single class of
topologically indistinguishable points.

Fix one representative in a class. Transposing it with any member of
the class and fixing the other points preserves every open set. These
homeomorphisms are distinct, so the class is countable.

Each code accounts for at most countably many points, so the bound
on the number of codes also bounds the size of the space. $\blacksquare$
