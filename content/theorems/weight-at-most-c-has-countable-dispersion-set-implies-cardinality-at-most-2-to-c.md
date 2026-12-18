---
name: A cardinality bound from weight at most the continuum and a countable dispersion set
kind: implication
hypotheses: [weight-at-most-c, has-countable-dispersion-set]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.basis_dispersion
---
## Statement

A space with [weight at most the continuum](../properties/weight-at-most-c.md)
and [a countable dispersion set](../properties/has-countable-dispersion-set.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Fix a basis of size at most $\mathfrak c$. Code each point by the subfamily
of members containing it. There are at most $2^{\mathfrak c}$ codes. Equal codes
give the same open neighbourhoods, since every open set is a union of
family members. Each code fibre therefore lies in a single class of
topologically indistinguishable points.

Each class has the indiscrete topology. Removing the countable
dispersion set leaves at most one point from each class, since a pair of
indistinguishable points is connected. Thus each class is countable.

Each code accounts for at most countably many points, so the bound
on the number of codes also bounds the size of the space. This extends the argument of TBE-OP-11028 to network codes. $\blacksquare$
