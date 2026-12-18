---
name: A cardinality bound from weight at most the continuum and no injective convergent sequence
kind: implication
hypotheses: [weight-at-most-c, ~has-nontrivial-convergent-sequence]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.NetworkMultiplicity.basis_sequence
---
## Statement

A space with [weight at most the continuum](../properties/weight-at-most-c.md)
and [no injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Fix a basis of size at most $\mathfrak c$. Code each point by the subfamily
of members containing it. There are at most $2^{\mathfrak c}$ codes. Equal codes
give the same open neighbourhoods, since every open set is a union of
family members. Each code fibre therefore lies in a single class of
topologically indistinguishable points.

An injective sequence within one class converges to every member of
that class. Thus every class is finite.

Each code accounts for at most countably many points, so the bound
on the number of codes also bounds the size of the space. This extends the argument of TBE-OP-11030 to network codes. $\blacksquare$
