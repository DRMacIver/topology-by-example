---
name: Local countability and weight at most continuum bound the cardinality by the continuum
kind: implication
hypotheses: [locally-countable, weight-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.LocallyCountableSpace.cardinality_of_weight
---
## Statement

Every [locally countable](../properties/locally-countable.md) space
of [weight at most $\mathfrak c$](../properties/weight-at-most-c.md)
has [at most $\mathfrak c$ points](../properties/cardinality-at-most-c.md).

## Proof

Fix a basis of size at most $\mathfrak c$. Every point lies in a
basic open set contained in a countable neighbourhood. Thus the
countable members of the basis cover the space. Their union has
cardinality at most $\mathfrak c\cdot\aleph_0=\mathfrak c$.
$\blacksquare$
