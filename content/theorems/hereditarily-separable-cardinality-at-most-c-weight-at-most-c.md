---
name: A weight bound for hereditarily separable spaces of size at most the continuum
kind: implication
hypotheses: [hereditarily-separable, cardinality-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.HereditarilySeparableSpace.weight_of_cardinality
lean_proof: "@TopologyByExample.HereditarilySeparableSpace.weight_of_cardinality X t h1 h2"
---
## Statement

Every [hereditarily separable](../properties/hereditarily-separable.md)
space of [cardinality at most the continuum](../properties/cardinality-at-most-c.md)
has [weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

Each closed set has a countable dense subset, whose closure in the
ambient space is precisely that closed set. There are at most
$\mathfrak c$ countable subsets, since a nonempty one can be listed
by a sequence with repetitions and
$\mathfrak c^{\aleph_0}=\mathfrak c$.
Thus there are at most $\mathfrak c$ closed sets and as many open
sets. All the open sets together form a basis. $\blacksquare$
