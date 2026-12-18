---
name: Toronto spaces of size $\mathfrak c$ with a closed discrete subset of size $\mathfrak c$ are discrete
kind: implication
hypotheses: [toronto, closed-discrete-continuum, cardinality-c]
conclusion: discrete
status: lean
lean: TopologyByExample.TorontoSpace.discrete_of_continuum
cross_ids:
  pi-base: [T000841]
---
## Statement

A [Toronto](../properties/toronto.md) space of
[cardinality $\mathfrak c$](../properties/cardinality-c.md) with a
[closed discrete subset of cardinality $\mathfrak c$](../properties/closed-discrete-continuum.md)
is [discrete](../properties/discrete.md).

## Proof

The discrete subspace has the cardinality of the whole space and
hence is homeomorphic to it. $\blacksquare$
