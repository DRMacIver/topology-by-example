---
name: "A cardinality bound from local countability and weight"
kind: implication
hypotheses: [locally-countable, weight-at-most-c]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.FibreRecognition.weight_bound
---
## Statement

A [locally countable](../properties/locally-countable.md) space of
[weight at most $\mathfrak c$](../properties/weight-at-most-c.md) has
[at most $2^{\mathfrak c}$ points](../properties/cardinality-at-most-2-to-c.md).

## Proof

Choose a basis of cardinality at most $\mathfrak c$. Associate to each
point the set of basic open sets containing it. Points with the same set
belong to every neighbourhood of one another. In particular they all lie
in a single countable neighbourhood. There are at most $2^{\mathfrak c}$
possible sets, each accounting for at most countably many points. $\blacksquare$
